"""Run with Python 3.11+, Pillow and pdftotext. This reads, never runs, printed commands."""
import csv
import json
import re
import subprocess
import sys
import tempfile
import zipfile
from datetime import datetime
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT/'ports/m5-mac'))
import report

require = report.require
source = 'a723f9d109bbec25ddbc973ad4d518159af30e7f'


def rows(name):
    with (HERE / name).open('r', encoding='utf8', newline='') as f:
        return list(csv.DictReader(f))


def read(path):
    return path.read_text(encoding='utf8')



def reject(check, reason):
    """A control passes only when the expected check fails for the expected reason."""
    try:
        check()
    except ValueError as error:
        if str(error) == f'Verification failed for {reason}':
            return
        raise
    raise ValueError(f'Accepted a deliberately wrong input for {reason}')


def registration(lines, unix, name):
    python = '.venv/bin/python3' if unix else r'.\.venv\Scripts\python.exe'
    installer = 'support/register_posim.py' if unix else r'support\windows\register_posim.py'
    pair = [python + ' ' + installer, python + ' -m jupyter kernelspec list']
    positions = [k for k in range(len(lines)-1) if lines[k:k+2] == pair]
    require(len(positions) == 2 and lines.count(pair[0]) == lines.count(pair[1]) == 2,
            name + ' registration pairs')
    first, last = positions
    require(lines[first-2:first] == ['cargo build --release --locked -p posim',
                                     'cd ..' if unix else 'Set-Location ..'], name + ' build first')
    return first,last


def check_registration_lines(lines, route):
    # Edit a list in memory. The real manual retains every command.
    args = (route['execution'] == 'Unix', route['file'])
    positions = registration(lines, *args)
    for k in positions:
        shortened = lines[:k]+lines[k+1:]
        reject(lambda: registration(shortened, *args), route['file'] + ' registration pairs')


def check_wrong_kernel(copy, src, label):
    # Work only on the temporary extraction. This test deliberately bypasses
    # file fingerprints, so that the metadata check must stand on its own.
    notebook = json.loads(read(copy))
    notebook['metadata']['kernelspec']['name'] = 'python3'
    invalid = copy.with_name('wrong-kernel.ipynb')
    invalid.write_text(json.dumps(notebook),encoding='utf8')
    reject(lambda: report.book(src,invalid,label),label+' kernel')


def check_manual():
    # Preserve the order of repeated commands and check complete printed lines.
    markdown = re.split(r'(?m)^## |^<a id="box[0-9]{2}[CW]"></a>\n', read(ROOT/'instructions.md'))
    sections = [s for s in markdown if re.match(r'0[1-6] |\s*### 0[1-6] ', s)]
    tex = read(ROOT/'instructions.tex').split('\\route{')[1:]
    pdf = subprocess.check_output(['pdftotext','-layout','-enc','UTF-8',str(ROOT/'instructions.pdf'),'-'],
                                  timeout=35).decode('utf8').split('\f')
    routes = rows('routes.csv')
    require(len(pdf) == 418 and len(sections) == len(tex) == len(routes) == 48, 'route count')
    commands = json.loads(read(HERE/'commands.json'))
    desktop = {r['project']: r['case'] for r in rows('windows.csv')}
    checked = 0
    for part, code, route in zip(sections,tex,routes):
        name = route['file']
        blocks = re.findall(r'\x60{3}(powershell|text|bash|xml)\n([\s\S]*?)\n\x60{3}', part)
        raw = [s for kind,s in blocks]
        require(raw == re.findall(r'\\begin\{Verbatim\}\n([\s\S]*?)\n\\end\{Verbatim\}',code), name)
        first,last = int(route['first_page']),int(route['last_page'])
        book = pdf[first-1:last]
        for n,page in enumerate(book,1):
            require(name in page and page.strip().endswith(str(first+n-1))
                    and f'PART {n} OF {len(book)}' in page, name)
        for key in ('registration_page','reopen_page'):
            page = pdf[int(route[key])-1]
            require('register_posim.py' in page and '-m jupyter kernelspec list' in page, name)
        lines = '\n'.join(raw).splitlines()
        check_registration_lines(lines,route)
        require(len(lines) == int(route['lines']),name)
        cursor = iter(x.strip() for x in '\n'.join(book).splitlines())
        for line in lines:
            if line.strip():
                require(line.strip() in cursor, line)
        require('Change Kernel...' in ''.join(book) and 'No Kernel' in ''.join(book),name)
        if route['execution'] != 'Windows desktop':
            continue
        project = name.split('/build/')[0].removesuffix('/lesson.ipynb')
        case = desktop[project]
        folder = 'Kelvin'+case.replace('R','')
        actual = iter(line for stage in commands[case].values() for line in stage)
        for kind, block in blocks:
            if kind == 'powershell':
                for line in block.splitlines():
                    if line in ('py install 3.14','winget install --id Gyan.FFmpeg --exact --source winget'):
                        continue
                    require(line.replace(folder,'KT20'+case) in actual, (case,line))
                    checked += 1
    require(checked == 990 and sum(int(r['lines']) for r in routes) == 5406,'manual totals')
    print('PASS 417 pages, 48 routes, 5406 printed lines, 990 Windows PowerShell lines')


def check_runs():
    runs = rows('windows.csv')
    stages = rows('stages.csv')
    native = rows('native.csv')
    require(len(stages) == 75 and len(runs) == 18 and len(native) == 36,'record counts')
    failed = {r['case'] for r in stages if r['result']=='FAIL'}
    require(failed == set(json.loads(read(HERE/'failures.json'))) == {'C04','C06','R06'}, 'failures')
    for s in stages:
        a,b,c = (datetime.fromisoformat(s[k+'_utc']) for k in ('start','end','limit'))
        require(a < b <= c and 0 < float(s['elapsed_s']) < 360 and (c-a).total_seconds() <= 360,s['case'])
    media = {(r['case'],r['file'].split('/')[-1]):r for r in rows('media.csv')}
    frames = rows('frames.csv')
    require(len(media) == 126 and len(frames) == 3456, 'media totals')
    with tempfile.TemporaryDirectory() as temp, zipfile.ZipFile(HERE/'sessions.zip') as z:
        require(z.testzip() is None and len(z.namelist()) == 54,'archive')
        for r in runs:
            case,project = r['case'],r['project']
            passed = {s['step'] for s in stages if s['case']==case and s['result']=='PASS'}
            phase = 'return' if case=='C04' else 'play' if case in failed else 'lab'
            require(passed == {'install','engine','build',phase},case)
            label = project.replace('/','-')
            j = json.loads(z.read(label+'.json'))
            src = ROOT/project/'lesson.ipynb'
            require(report.sha(src) == j['original'] == r['notebook_sha256']
                    and j['machine']['revision'] == r['commit'] == source, project)
            require(j['kernel'] == j['reopened']['kernel'] == r['kernel'] == 'posim'
                    and j['reopened']['shutdown'] == j['shutdown'] == 'clean'
                    and j['priorReplies'] == 0 and j['verifiedAfterSave']
                    and j['reopened']['saved'] == j['saved'] == r['saved_sha256'],project)
            for kind in ('saved','practice'):
                copy = Path(temp)/'copy.ipynb'
                copy.write_bytes(z.read(label+'-'+kind+'.ipynb'))
                require(report.sha(copy) == r[kind+'_sha256'],label)
                count,answers = report.book(src,copy,label)
                if kind == 'saved':
                    check_wrong_kernel(copy,src,label)
                require(count == j['codeCells'] == j['practice']['shiftEnter']
                        == j['practice']['restartAndRunAll'] == int(r['direct_cells']) == int(r['cells'])
                        and len(answers) == j['replies'] == j['reopened']['replies']
                        == int(r['direct_replies']) == int(r['replies']),case)
            other = [x for x in native if x['file']==project+'/lesson.ipynb']
            require({x['system'] for x in other} == {'register (macos-15)','register (ubuntu-26.04)'},case)
            for x in other:
                t = datetime.fromisoformat(x['end_utc'])-datetime.fromisoformat(x['start_utc'])
                require(x['status']=='success' and x['cells']==r['cells'] and x['replies']==r['replies']
                        and 0 < t.total_seconds() <= 360 and '/runs/50649092111/job/' in x['job'],case)
            require({x['name'] for x in j['media']} == {Path(f).name for f in report.MEDIA},case)
            for item in j['media']:
                m = media[case,item['name']]
                require(m['sha256'] == item['sha256'],case)
                if 'encoded' in item:
                    times = item['times']
                    require(item['encoded'] == 96 and item['end'] == item['duration'] == 8
                            and item['dropped'] == int(m['dropped']) and times == sorted(set(times))
                            and len(times) == int(m['times']) >= 90 and times[0] <= 100 and times[-1]>7800,case)
                    found = [f for f in frames if f['case']==case and f['file']==m['file']]
                    require([int(f['frame']) for f in found]==list(range(1,97))
                            and all(re.fullmatch('[a-f0-9]{64}',f['rgb_sha256']) for f in found),case)
                else:
                    require(item['pixelsEqual'] and item['size']==[1000,560],case)
    require([sum(int(r[key] or 0) for r in runs) for key in ('cells','replies','tests','comparisons')]
            == [60,366,25,177], 'totals')
    require([sum(int(r[k] or 0) for r in media.values()) for k in ('times','dropped')]==[3416,9], 'playback')
    print('PASS all 18 saved and practice copies, 36 native checks, 126 media and 3456 frame records')


def check_claims():
    claims = rows('claims.csv')
    md = read(ROOT/'PROVENANCE.md')
    require(len(claims) == 5 and {x['id'] for x in claims} == {f'GUIDE-50649092111-{i}' for i in range(1,6)},'IDs')
    for row in claims:
        require(md.count(row['id'])==1 and md.count(row['statement'])==1
                and row['status']=='COMPUTED' and all((HERE/f).is_file() for f in row['evidence'].split()),row['id'])
    entries = read(HERE/'SHA256SUMS').splitlines()
    require({s[66:] for s in entries} == {p.name for p in HERE.iterdir() if p.is_file()
                                         and p.name!='SHA256SUMS'},'manifest')
    for entry in entries:
        require(report.sha(HERE/entry[66:])==entry[:64],entry)
    print('PASS 114 negative controls, evidence fingerprints and five claims')


if __name__ == '__main__':
    check_manual()
    check_runs()
    check_claims()
