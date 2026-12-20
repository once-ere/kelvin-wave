"""Recheck run 50644142155 from the repository root with Python 3.11+ and Pillow.

No network, kernel, installed license or GitHub artifact is needed for these
checks. This reads browser evidence. It does not run or simulate a browser.
"""
import csv
from datetime import datetime
import hashlib
import json
import re
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import zipfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'ports/m5-mac'))
import report

REVISION = '7f878e41014d221e5c23f7f61d3511f96bfadf6d'
require = report.require


def rows(name):
    with (HERE / name).open(encoding='utf-8', newline='') as source:
        return list(csv.DictReader(source))


def index(name, key):
    data = rows(name)
    result = {r[key]: r for r in data}
    require(len(result) == len(data), name + ' duplicate key')
    return result


def check_stages():
    jobs = index('stages.csv', 'stage')
    wanted = {'engine', 'archive'} | {
        f'{task}-{pair}' for task in ('readers', 'publishers', *report.EDITIONS)
        for pair in ('12', '34', '56')}
    require(set(jobs) == wanted, 'job list')
    for name, j in jobs.items():
        require(j['job_url'].endswith('/runs/50644142155/job/' + j['job_id']), name)
        start, command, limit, finish, end = [
            datetime.fromisoformat(j[k + '_utc']) for k in
            ('job_start', 'work_start', 'work_deadline', 'work_end', 'job_end')]
        require(j['result'] == 'PASS' and j['command'] == 'bash ports/m5-mac/bounded.sh ' + name
                and 0 < (end - start).total_seconds() == int(j['job_seconds']) <= 360
                and (limit - command).total_seconds() == 300 and command < finish <= limit, name)
    outputs = {(r['project'], r['file']): r['sha256'] for r in rows('outputs.csv')}
    licensed = rows('../wolfram-d1077b4/rebuilt.csv')
    require(len(outputs) == 234 and len(licensed) == 114, 'publication counts')
    for item in licensed:
        key = (item['lesson'] + '/wolframscript', item['file'])
        require(outputs[key] == item['sha256'], key)
    return outputs


def check_evidence():
    builds = check_stages()
    phases = index('phases.csv', 'project')
    binaries = index('binaries.csv', 'executable')
    require(len(binaries) == 13 and len(phases) == 18, 'native binaries and sessions')
    reference = {(r['project'], r['file'], int(r['picture'])): r['rgb24_sha256']
                 for r in rows('../first-install-66c79bf/decoded.csv') if r['runner'] == 'ubuntu-26.04'}
    rendered = rows('rendered.csv')
    require(len(reference) == 3546 and len(rendered) == 2364, 'reference count')
    for r in rendered:
        key = (r['project'], r['file'], int(r['picture']))
        require(float(r['mean_error']) <= 6 and int(r['max_block_error']) <= 55, key)
        reference[key] = r['rgb24_sha256']
    models = index('models.csv', 'project')
    summaries = index('sessions.csv', 'project')
    movies = {(r['project'], r['file']): r for r in rows('playback.csv')}
    require(len(movies) == 36, 'movie count')
    answers, pictures, media = [], [], []
    screens = {(r['project'], r['file']): r for r in rows('screens.csv')}
    events = {(r['project'],r['file']): r for r in rows('events.csv')}
    require(len(events) == 36, 'playback history')
    cross = {(r['project'], r['file']): r for r in rows('cross-decode.csv')}
    require(len(screens) == 90 and len(cross) == 36, 'independent measurements')
    with TemporaryDirectory() as temp, zipfile.ZipFile(HERE / 'sessions.zip') as z:
        require(z.testzip() is None and len(z.namelist()) == 54, 'session archive')
        for edition in report.EDITIONS:
            for lesson in report.SUBJECTS:
                project = lesson + '/' + edition
                tag = lesson + '-' + edition
                src = ROOT / project / 'lesson.ipynb'
                info = json.loads(z.read(tag + '.json'))
                m, p = info['machine'], phases[project]
                reader = lesson + '/rust/target/release/' + lesson[3:]
                require(m['platform'] == 'Linux x86_64' and m['revision'] == REVISION
                        and m['engine'] == report.LINUX_ENGINE and info['project'] == project
                        and m['calculator'] == binaries['.upstream/target/release/posim']['executable_sha256']
                        and info['executable'] == binaries[reader]['executable_sha256'], tag)
                require(report.sha(src) == p['notebook_sha256'] == info['original']
                        and info['priorReplies'] == 0 and info['kernel'] == 'posim'
                        and info['shutdown'] == info['reopened']['shutdown'] == 'clean', tag)
                if edition != 'rust':
                    require(info['buildRegister'] == builds[project, 'verification/SHA256SUMS']
                            and info['original'] == builds[project, 'lesson.ipynb'], tag)
                for kind in ('saved', 'practice'):
                    target = Path(temp) / 'copy.ipynb'
                    target.write_bytes(z.read(tag + '-' + kind + '.ipynb'))
                    require(report.sha(target) == p[kind + '_sha256'], tag + ' ' + kind)
                    cells, replies = report.book(src, target, tag)
                    require(info['practice']['shiftEnter'] == info['practice']['restartAndRunAll']
                            == info['codeCells'] == cells and len(replies) == info['replies']
                            == info['reopened']['replies'], tag)
                require(info['saved'] == info['reopened']['saved'] == p['saved_sha256']
                        == summaries[project]['saved_sha256'], tag)
                answers.extend((project, *r) for r in replies)
                # Check each position and field-colour test against the same limits
                # as support/src/draw/audit.rs and profiles.rs.
                counts = [int(n) for pair in re.findall(r'\[(\d+), (\d+)\]', info['model'])
                          for n in pair]
                error = float(re.search(r'error ([0-9.]+) / 255', info['model'])[1])
                fields = list(models[project].values())[1:]
                require(len(counts) == 6 and min(counts) >= 475 and 0 <= error < 5
                        and counts == [int(n) for n in fields[:6]]
                        and error == float(fields[6]), tag + ' model')
                require(len(info['media']) == 7 and {i['name'] for i in info['media']}
                        == {Path(n).name for n in report.MEDIA}, tag + ' media')
                for item in info['media']:
                    name = next(n for n in report.MEDIA if Path(n).name == item['name'])
                    digest = (report.sha(src.parent / name) if edition == 'rust'
                              else builds[project, name])
                    require(item['sha256'] == digest, tag + ' ' + name)
                    if 'encoded' in item:
                        row = movies[project, name]
                        other = cross[project, name]
                        actual = hashlib.sha256(b''.join(bytes.fromhex(d) for d in item['rgb'])).hexdigest()
                        require(other['file_sha256'] == digest and other['frames'] == '96'
                                and other['linux_ordered_digests_sha256'] == actual
                                and other['windows_ordered_digests_sha256'] == actual, tag)
                        timeline = item['events']
                        require(timeline == json.loads(events[project, name]['events_ms'])
                                and any(e[0] == 'playing' for e in timeline)
                                and not any(e[0] == 'error' for e in timeline), tag)
                        clock = {round(i * 1000 / 12) for i in range(96)}
                        require(item['times'] == list(map(int, row['times_ms'].split()))
                                and set(item['times']) <= clock
                                and sorted(clock - set(item['times'])) == list(map(int, row['missing_time_ms'].split()))
                                and 3.4 <= item['captureOnReplay'][0] <= item['captureOnReplay'][1] < 8, tag)
                        require(item['duration'] == item['end'] == 8 and item['encoded'] == 96
                                and item['dropped'] == int(row['dropped'])
                                and len(item['times']) == int(row['distinct_notifications']) >= 90
                                and item['times'] == sorted(set(item['times']))
                                and item['times'][0] <= 100 and item['times'][-1] > 7800, tag)
                        extra = (8, len(item['times']), item['dropped'])
                    else:
                        screen = screens[project, name]
                        require(screen['matching_pixels'] == '560000'
                                and screen['first_row_zero_based'] in ('0', '1'), tag)
                        require(item['pixelsEqual'] and item['size'] == [1000, 560], tag)
                        extra = ('', '', '')
                    media.append((project, name, digest, len(item['rgb']), *extra))
                    for i, d in enumerate(item['rgb'], 1):
                        require(reference[project, name, i] == d, (tag, name, i))
                        pictures.append((project, name, i, d))
    require(rows('replies.csv') == rows('../mac-staged-8ff7550/replies.csv'), 'cross-platform replies')
    for data, name, expected in ((answers, 'replies.csv', 366), (pictures, 'decoded.csv', 3546),
                                 (media, 'media.csv', 126)):
        require(len(data) == expected and sorted(tuple(map(str, r)) for r in data) ==
                sorted(tuple(r.values()) for r in rows(name)), name)
    require(sum(int(r['cells']) for r in summaries.values()) == 60
            and sum(int(r['comparisons']) for r in summaries.values()) == 177, 'totals')


def check_claims():
    ledger = index('claims.csv', 'id')
    require(set(ledger) == {f'LINUX-50644142155-{i}' for i in range(1, 5)}, 'claim identifiers')
    document = (ROOT / 'PROVENANCE.md').read_text(encoding='utf-8')
    for key, row in ledger.items():
        require(document.count(key) == 1 and row['statement'] in document
                and row['revision'] == REVISION and row['status'] == 'COMPUTED', key)
        for name in row['evidence'].split():
            require((HERE / name).is_file() and (HERE / name).stat().st_size > 0, name)
    lines = (HERE / 'SHA256SUMS').read_text(encoding='ascii').splitlines()
    names = {line[66:] for line in lines}
    require(len(lines) == len(names) and names == {p.name for p in HERE.iterdir()
            if p.is_file() and p.name != 'SHA256SUMS' and not p.name.startswith('.')}, 'manifest')
    for line in lines:
        digest, name = line.split('  ', 1)
        require(hashlib.sha256((HERE / name).read_bytes()).hexdigest() == digest, name)


if __name__ == '__main__':
    check_evidence()
    check_claims()
    print('PASS 17 job records, 18 sessions, 36 saved copies, 366 replies, 126 media and 3546 pictures')
