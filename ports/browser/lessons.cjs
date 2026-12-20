// End-to-end JupyterLab tests. The projects themselves calculate the numbers,
// draw the plots and independently check the decoded movie frames.
'use strict';
const assert = require('node:assert/strict');
const { spawn, execFileSync } = require('node:child_process');
const { createHash } = require('node:crypto');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { setTimeout: sleep } = require('node:timers/promises');
const { chromium } = require('playwright-core');

const guide = process.env.KELVIN_GUIDE_TEST === '1';
const cargoArgs = action => ['run', '--release', '--locked', '--', action];
const root = path.resolve(__dirname, '../..');
const evidence = path.join(root, 'support/target/browser-evidence');
const copyRoot = require.main === module ? fs.mkdtempSync(path.join(os.tmpdir(), 'kelvin-lab-')) : null;
const files = ['geometry.png', 'balance.png', 'comparison.png', 'field.png',
               'wave.webm', 'profiles.png', 'profiles.webm'];
const clock = Array.from({length: 96}, (_, i) => Math.round(i * 1000 / 12));
const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const read = file => JSON.parse(fs.readFileSync(file, 'utf8'));
const plain = s => Array.isArray(s) ? s.join('') : s;
const code = book => book.cells.filter(c => c.cell_type === 'code');
const command = (exe, args, cwd = root) =>
    execFileSync(exe, args, {cwd, encoding: 'utf8', timeout: 90000}).trim();

// The new instance has its own temporary notebooks, credentials and workspace.
// Run each compiled lesson's actual "lab" command from its own scratch copy.
function prepare(project) {
    const dir = path.join(copyRoot, project, 'rust');
    fs.cpSync(path.join(root, project, 'rust'), dir, {
        recursive: true,
        filter: p => !['target', '.ipynb_checkpoints'].includes(path.basename(p))
    });
    const file = path.join(dir, 'lesson.ipynb');
    const original = read(file);
    const empty = structuredClone(original);
    for (const cell of code(empty)) {
        cell.outputs = [];
        cell.execution_count = null;
    }
    fs.writeFileSync(file, JSON.stringify(empty));
    assert.ok(code(read(file)).every(c => !c.outputs.length && c.execution_count === null));
    // Reuse only this project's compiled files when repeating the exact
    // Cargo commands from the beginner guide in a disposable notebook copy.
    if (guide) fs.symlinkSync(path.join(root, project, 'rust', 'target'), path.join(dir, 'target'), 'dir');
    const config = path.join(dir, 'target/config');
    fs.mkdirSync(config, {recursive: true});
    // Playwright opens the browser on this machine. Keep Jupyter authentication on.
    fs.writeFileSync(path.join(config, 'jupyter_server_config.py'),
        'c.ServerApp.open_browser = False\nc.ServerApp.ip = "127.0.0.1"\n');
    const bin = path.join(root, project, 'rust', 'target/release', project.slice(3));
    return {project, file, original, dir, bin, config};
}

async function waitFor(condition, description, ms = 45000) {
    const until = Date.now() + ms;
    do {
        const value = await condition();
        if (value) return value;
        await sleep(200);
    } while (Date.now() < until);
    throw Error('Timed out waiting for ' + description);
}

function checkSave(original, saved) {
    assert.equal(saved.metadata.kernelspec.name, 'posim');
    assert.equal(saved.cells.length, original.cells.length);
    let number = 0;
    const replies = [];
    saved.cells.forEach((cell, i) => {
        const reference = original.cells[i];
        assert.equal(cell.cell_type, reference.cell_type);
        assert.ok(plain(cell.source) === plain(reference.source), 'Source changed in cell ' + i);
        if (cell.cell_type !== 'code') return;
        assert.equal(cell.execution_count, ++number);
        assert.equal(cell.outputs.length, reference.outputs.length);
        cell.outputs.forEach((output, j) => {
            assert.equal(output.output_type, 'execute_result');
            const text = plain(output.data['text/plain']);
            assert.equal(text, plain(reference.outputs[j].data['text/plain']));
            replies.push(text);
        });
    });
    return {cells: saved.cells.length, codeCells: number, priorReplies: 0,
            replies: replies.length, last: replies.at(-1)};
}

// Obtain the actual encoded frame times separately from the browser. Playback
// callbacks concern presentation and can miss frames, particularly time zero.
function probe(file) {
    const meta = JSON.parse(command('ffprobe', ['-v','error','-select_streams','v:0',
        '-show_entries','stream=codec_name,width,height,avg_frame_rate:frame=best_effort_timestamp_time:format=duration',
        '-of','json',file]));
    const s = meta.streams[0];
    assert.deepEqual([s.codec_name, s.width, s.height, s.avg_frame_rate,
                      Number(meta.format.duration)], ['av1', 1000, 560, '12/1', 8]);
    const times = meta.frames.map(frame => Math.round(1000 * Number(frame.best_effort_timestamp_time)));
    assert.deepEqual(times, clock);
    return times.length;
}

async function inspectImage(img, file, shot) {
    const data = fs.readFileSync(file);
    // Compare the image JupyterLab actually drew with a second decode of the
    // checked-in file. This detects swapped pictures even at identical sizes.
    const size = await img.evaluate(async (element, base64) => {
        const reference = new Image();
        reference.src = 'data:image/png;base64,' + base64;
        await Promise.all([element.decode(), reference.decode()]);
        const canvas = document.createElement('canvas');
        canvas.width = reference.naturalWidth;
        canvas.height = reference.naturalHeight;
        const ctx = canvas.getContext('2d', {willReadFrequently: true});
        function pixels(source) {
            ctx.clearRect(0, 0, canvas.width, canvas.height);
            ctx.drawImage(source, 0, 0);
            return ctx.getImageData(0, 0, canvas.width, canvas.height).data;
        }
        const a = pixels(reference), b = pixels(element);
        if (a.some((v, i) => v !== b[i])) throw Error('Different image pixels');
        return [element.naturalWidth, element.naturalHeight];
    }, data.toString('base64'));
    assert.deepEqual(size, [1000, 560]);
    await img.screenshot({path: shot});
    return {name: path.basename(file), sha256: hash(data), size, pixelsEqual: true};
}

async function play(page, video, file, shot) {
    const encoded = probe(file);
    // Wait for the player to know the duration before clicking play.
    await waitFor(() => video.evaluate(v => v.readyState >= 1 && v.duration === 8),
                  'video metadata for ' + path.basename(file), 15000);
    await video.evaluate(v => {
        if (!v.controls || v.error) throw Error('Video is unavailable');
        v.testTimes = [];
        // Keep playback interruptions separate from dropped frames and the
        // intentional pause on replay. Report media time in milliseconds.
        v.testEvents = [];
        for (const name of ['playing', 'waiting', 'stalled', 'pause', 'seeking', 'error', 'ended']) {
            v.addEventListener(name, () => {
                if (!(v.ended && name === 'pause')) {
                    v.testEvents.push([name, Math.round(v.currentTime * 1000)]);
                }
            });
        }
        const observe = (_, frame) => {
            v.testTimes.push(Math.round(frame.mediaTime * 1000));
            if (!v.ended) v.requestVideoFrameCallback(observe);
        };
        v.requestVideoFrameCallback(observe);
    });
    // A real click on the centre of Chromium's native media player starts it.
    await video.click();
    await page.mouse.move(3, 3);
    await waitFor(() => video.evaluate(v => v.currentTime >= 3.4), 'motion in ' + file, 20000);
    await waitFor(() => video.evaluate(v => v.ended), 'end of ' + file, 20000);
    const result = await video.evaluate(v => {
        const q = v.getVideoPlaybackQuality();
        return {duration: v.duration, end: v.currentTime, width: v.videoWidth,
                height: v.videoHeight, dropped: q.droppedVideoFrames,
                total: q.totalVideoFrames, events: v.testEvents, times: [...new Set(v.testTimes)]};
    });
    assert.deepEqual([result.duration, result.end, result.width, result.height], [8, 8, 1000, 560]);
    assert.ok(result.times.every(t => clock.includes(t)), 'Unexpected presentation time');
    assert.ok(result.times.length >= 90 && result.times[0] <= 100 && result.times.at(-1) > 7800,
              'Incomplete playback ' + JSON.stringify(result));
    // Taking a screenshot can temporarily delay the display of frames.
    // Complete the uninterrupted measurement first. Replay the same player
    // only for the still image, and record the interval of that capture.
    await video.evaluate(v => v.play());
    await waitFor(() => video.evaluate(v => !v.paused && v.currentTime >= 3.4 && v.currentTime < 8),
                  'replay of ' + file, 15000);
    const before = await video.evaluate(v => v.currentTime);
    await video.screenshot({path: shot});
    const after = await video.evaluate(v => { v.pause(); return v.currentTime; });
    assert.ok(before >= 3.4 && after >= before && after < 8);
    return {name: path.basename(file), sha256: hash(fs.readFileSync(file)), encoded, ...result,
            captureOnReplay: [before, after]};
}

// JupyterLab adds cells to the page as the reader scrolls. Work only with
// visible cells. Centring one item can move a second one out of view.
async function inspectMedia(page, dir, label, destination = evidence) {
    const notebook = page.locator('.jp-Notebook').first();
    const seen = new Map();
    const wheel = async delta => {
        await page.mouse.move(870, 510);
        await page.mouse.wheel(0, delta);
        await sleep(280);
    };
    await wheel(-80000);
    await sleep(650);
    for (let n = 0; n < 100 && seen.size < files.length; ++n) {
        const visible = await notebook.evaluate(nb => {
            const panel = nb.getBoundingClientRect();
            return Array.from(nb.querySelectorAll('.jp-RenderedMarkdown img, video'))
                .filter(el => {
                    const r = el.getBoundingClientRect();
                    return r.width > 0 && r.top < panel.bottom && r.bottom > panel.top;
                }).map(el => el.getAttribute('src').split('/').pop().split('?')[0]);
        });
        const name = visible.find(s => files.includes(s) && !seen.has(s));
        if (!name) {
            await wheel(465);
            continue;
        }
        const movie = name.endsWith('.webm');
        const tag = movie ? 'video' : 'img';
        const el = notebook.locator(tag + '[src*="' + name + '"]').first();
        await el.evaluate(item => item.scrollIntoView({block: 'center'}));
        await sleep(460);
        const box = await el.boundingBox();
        assert.ok(box && box.width > 350 && box.height > 190, 'Image too small ' + name);
        const folder = movie ? 'videos' : ['comparison.png', 'profiles.png'].includes(name) ? 'graphs' : 'figures';
        const file = path.join(dir, folder, name);
        const shot = path.join(destination, label + '-' + name + '.png');
        const measurement = movie ? await play(page, el, file, shot) : await inspectImage(el, file, shot);
        seen.set(name, measurement);
        console.log(label, name, movie ? [measurement.end, measurement.times.length, measurement.dropped] : 'pixels match');
    }
    assert.deepEqual([...seen.keys()].sort(), [...files].sort());
    return [...seen.values()];
}

// The normal File menu shutdown must already have succeeded for a pass.
// This fallback runs only after failure. Stopping just the launcher can
// leave a Python child holding its output pipes open on macOS.
async function stopFailedServer(launcher, closed, grace = 10000) {
    const stopped = ms => Promise.race([
        closed.then(() => true), sleep(ms, false, {ref: false})
    ]);
    if (await stopped(grace)) return;
    assert.ok(launcher.pid > 1);
    const stopGroup = signal => {
        try { process.kill(-launcher.pid, signal); }
        catch (e) { if (e.code !== 'ESRCH') throw e; }
    };
    stopGroup('SIGTERM');
    if (!await stopped(6000)) stopGroup('SIGKILL');
    assert.ok(await stopped(4000), 'Test server still has open pipes');
}

// Regression test for an orphaned child. The parent launches a waiting
// subprocess that inherits the same pipes. Neither belongs to a user.
async function testCleanup() {
    const fixture = `
        const {spawn} = require('node:child_process');
        spawn(process.execPath, ['-e', 'console.log("ready"); setInterval(() => {}, 1000)'],
              {stdio: 'inherit'});
    `;
    const child = spawn(process.execPath, ['-e', fixture], {detached: true, stdio: ['ignore','pipe','pipe']});
    const closed = new Promise(resolve => child.once('close', resolve));
    let ready = false;
    child.stdout.on('data', text => { ready = String(text).includes('ready'); });
    try {
        await waitFor(() => ready, 'cleanup test child', 6000);
    } finally {
        await stopFailedServer(child, closed, 100);
    }
    console.log('PASS cleanup of test process and its child');
}

async function run(browser, project, machine) {
    const label = project.slice(0, 2);
    const {dir, bin, file, original, config} = prepare(project);
    const context = await browser.newContext({viewport: {width: 1500, height: 1040}, deviceScaleFactor: 1});
    const page = await context.newPage();
    page.setDefaultTimeout(28000);
    const env = {...process.env, JUPYTER_CONFIG_DIR: config,
                 JUPYTERLAB_SETTINGS_DIR: path.join(config, 'settings')};
    // On both native Unix targets, give just this test server its own
    // process group. A failed browser test must also stop its Python child.
    const launcher = spawn(guide ? 'cargo' : bin, guide ? cargoArgs('lab') : ['lab'], {
        cwd: dir, env, detached: true, stdio: ['ignore','pipe','pipe']
    });
    // Never print or upload a server's private login URL.
    let log = '', secret = '', address;
    for (const stream of [launcher.stdout, launcher.stderr]) {
        stream.on('data', chunk => { log += String(chunk); });
    }
    const closed = new Promise(resolve => launcher.once('close', resolve));
    const rt = path.join(dir, 'target/jupyter/runtime');
    let stage;
    let timer;
    // A timed-out browser call or an inherited server pipe must not occupy
    // the entire job. Keep the failing lesson and operation in the job log.
    function progress(name, limit = 75000) {
        stage = name;
        console.log(project, 'starting', stage);
        clearTimeout(timer);
        timer = setTimeout(() => {
            console.error(project, 'timeout during', stage);
            process.exit(1);
        }, limit);
    }
    progress('server start');
    try {
        const record = await waitFor(() => {
            if (launcher.exitCode !== null) throw Error('Launcher exited at startup');
            if (!fs.existsSync(rt)) return false;
            const name = fs.readdirSync(rt).find(f => /^jpserver-\d+\.json$/.test(f));
            if (!name) return false;
            try { return read(path.join(rt, name)); } catch { return false; }
        }, stage);
        assert.ok(record.token && Number.isInteger(record.port));
        secret = record.token;
        address = 'http://127.0.0.1:' + record.port;
        progress('notebook load');
        await page.goto(address + '/lab/tree/lesson.ipynb?token=' + encodeURIComponent(secret),
                        {waitUntil: 'domcontentloaded'});
        // JupyterLab can render another Markdown cell before rendering the
        // title. Wait for the title of this exact project to become visible.
        const title = 'Using this notebook · ' + project;
        const heading = page.locator('.jp-Notebook .jp-RenderedMarkdown h1')
            .filter({hasText: title}).first();
        await heading.waitFor({state: 'visible'});
        assert.ok((await heading.innerText()).includes(title));
        const idle = () => page.waitForFunction(() => document.body.innerText.includes('posim (physical_object) | Idle'));
        await idle();
        await heading.click();
        await sleep(700);
        progress('Run All Cells');
        const menu = name => page.locator('.lm-MenuBar-item').filter({hasText: name}).first().click();
        const action = name => page.locator('.lm-Menu-itemLabel').filter({hasText: name}).first().click();
        await menu(/^Run$/);
        await action(/^Run All Cells$/);
        await sleep(1900);
        await idle();
        progress('save');
        if (guide) {
            await menu(/^File$/);
            await action(/^Save Notebook$/);
        } else {
            await page.keyboard.press('ControlOrMeta+s');
        }
        const saved = await waitFor(() => {
            try {
                const book = read(file);
                return code(book).every(c => c.execution_count !== null) && book;
            } catch { return false; }
        }, stage, 15000);
        const summary = checkSave(original, saved);
        console.log(project, 'saved', JSON.stringify(summary));
        progress('media', 120000);
        const media = await inspectMedia(page, dir, label);
        progress('File menu shutdown');
        await menu(/^File$/);
        await action(/^Shut Down(?:…|\.\.\.)?$/);
        await page.locator('.jp-Dialog button').filter({hasText: /^Shut Down$/}).click();
        await waitFor(() => launcher.exitCode !== null, stage);
        assert.equal(await closed, 0);
        assert.ok(/Kernel shutdown:/.test(log) && /shutdown request/.test(log));
        assert.ok(!/Traceback \(most recent call last\)|Fatal Python error|Exception ignored|^\[E /m.test(log));
        assert.ok(!fs.readdirSync(rt).some(f => /^(jpserver-|kernel-)/.test(f)));
        progress('Rust check of the actual browser save');
        const check = guide ? command('cargo', cargoArgs('check'), dir) : command(bin, ['check'], dir);
        assert.match(check, /PASS/);
        checkSave(original, read(file));
        const info = {project, machine, ...summary, media, check, shutdown: 'clean',
                      original: hash(fs.readFileSync(path.join(root, project, 'rust', 'lesson.ipynb'))),
                      saved: hash(fs.readFileSync(file)), executable: hash(fs.readFileSync(bin))};
        if (guide) {
            progress('fresh kernel after browser shutdown', 120000);
            info.execute = command('cargo', cargoArgs('execute'), dir);
            assert.ok(info.execute.includes(summary.replies + ' posim outputs match the freshly executed notebook'));
            assert.match(info.execute, /PASS/);
        }
        fs.writeFileSync(path.join(evidence, label + '.json'), JSON.stringify(info, null, 2));
        console.log('PASS', project, check);
    } catch (error) {
        // A viewport screenshot contains no browser address bar or server logs.
        if (!page.isClosed() && stage !== 'notebook load') {
            await page.screenshot({path: path.join(evidence, label + '-error.png')}).catch(() => {});
        }
        const detail = String(error).replaceAll(secret || 'unused', '[removed]').replace(/token=[^\s"']+/g, 'token=[removed]');
        console.error(project, stage, detail.slice(0, 650));
        process.exitCode = 1;
    } finally {
        progress('closing the browser context');
        await context.close();
        if (address && launcher.exitCode === null) {
            // Only the loopback test instance we started can receive this token.
            await fetch(address + '/api/shutdown', {method: 'POST', redirect: 'error',
                headers: {Authorization: 'token ' + secret}, signal: AbortSignal.timeout(4000)}).catch(() => {});
        }
        if (process.exitCode) await stopFailedServer(launcher, closed);
        clearTimeout(timer);
    }
}

async function main() {
    fs.mkdirSync(evidence, {recursive: true});
    fs.symlinkSync(path.join(root, '.upstream'), path.join(copyRoot, '.upstream'), 'dir');
    if (guide) fs.symlinkSync(path.join(root, 'support'), path.join(copyRoot, 'support'), 'dir');
    const projects = fs.readdirSync(root).filter(p => /^0[1-6]-/.test(p)).sort();
    assert.equal(projects.length, 6);
    await testCleanup();
    const browser = await chromium.launch({headless: false, timeout: 45000});
    try {
        const machine = {
            revision: command('git', ['rev-parse', 'HEAD']),
            engine: command('git', ['-C','.upstream','rev-parse','HEAD']),
            calculator: hash(fs.readFileSync(path.join(root, '.upstream/target/release/posim'))),
            platform: command('uname', ['-sm']),
            rust: command('rustc', ['-V']), python: command('python3', ['-V']),
            lab: command('python3', ['-m','jupyterlab','--version']),
            browser: browser.version(), playwright: require('playwright-core/package.json').version
        };
        console.log(machine);
        for (const project of projects) {
            await run(browser, project, machine);
            if (process.exitCode) break;
        }
    } finally {
        const quit = setTimeout(() => {
            console.error('Browser did not close');
            process.exit(1);
        }, 30000);
        await browser.close();
        clearTimeout(quit);
    }
}
module.exports = {waitFor, checkSave, inspectMedia, stopFailedServer, testCleanup};
if (require.main === module) main().then(() => {
    // Success already requires the server, kernel and browser to exit.
    // If the event loop still has active work, report it explicitly.
    setTimeout(() => {
        console.error('Unexpected handles after teardown', process.getActiveResourcesInfo());
        process.exit(1);
    }, 15000).unref();
}).catch(error => { console.error(error); process.exit(1); });
