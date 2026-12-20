// Use the host platform's rustSolveIt and an isolated copy of the selected
// publication. Publishers are not needed to execute their posim notebooks.
'use strict';
const assert = require('node:assert/strict');
const {execFileSync} = require('node:child_process');
const {createHash} = require('node:crypto');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const {chromium} = require('playwright-core');
const {testCleanup} = require('./lessons.cjs');
const {decode} = require('./frames.cjs');
const digest = file => createHash('sha256').update(fs.readFileSync(file)).digest('hex');
const call = (cwd, program, ...args) => execFileSync(program, args, {
    cwd, encoding:'utf8', timeout:120000
}).trim();

// Never copy a previous session's server credentials or a local build.
function prepare(root, project) {
    const workspace = fs.mkdtempSync(path.join(os.tmpdir(), 'kelvin-native-'));
    fs.symlinkSync(path.join(root,'.upstream'), path.join(workspace,'.upstream'), 'dir');
    const dir = path.join(workspace, project);
    fs.mkdirSync(path.dirname(dir));
    const rebuilt = process.env.KELVIN_REBUILT === '1' && !project.endsWith('/rust');
    if (rebuilt) {
        // Copy only registered products, never compiler files or Jupyter
        // configuration. A missing build must not select the published copy.
        const source = path.join(root,project,'build');
        const register = 'verification/SHA256SUMS';
        const rows = fs.readFileSync(path.join(source,register),'utf8').trimEnd().split('\n');
        assert.equal(rows.length,18);
        for (const line of rows) {
            const match = line.match(/^([0-9a-f]{64})  ((?:[a-z]+\/)?[a-zA-Z_]+\.[a-zA-Z]+)$/);
            assert.ok(match,'Invalid register entry');
            const from = path.join(source,match[2]), to = path.join(dir,match[2]);
            fs.mkdirSync(path.dirname(to),{recursive:true});
            fs.copyFileSync(from,to,fs.constants.COPYFILE_EXCL);
            assert.equal(digest(to),match[1]);
        }
        fs.copyFileSync(path.join(source,register),path.join(dir,register));
    } else {
        fs.cpSync(path.join(root,project),dir,{
            recursive:true,
            filter:file=>!['build','target','.ipynb_checkpoints'].includes(path.basename(file))
        });
    }
    const study = project.split('/')[0];
    // Follow the exact row in step 6. Link only the compiled reader into
    // this disposable copy. Each lesson keeps its own Jupyter files.
    const guide = fs.readFileSync(path.join(root,'ports/README.md'),'utf8');
    const rows = guide.split('\n').filter(line=>line.includes('`cd "$HOME/kelvin-wave/'+project+'"`'));
    assert.equal(rows.length,1,'Missing or duplicate launch row for '+project);
    const relative = rows[0].match(/`reader=([^`]+)`/)[1];
    assert.equal(relative,'../rust/target/release/'+study.slice(3));
    const bin = path.resolve(dir,relative);
    fs.mkdirSync(path.dirname(bin),{recursive:true});
    fs.symlinkSync(path.join(root,study,'rust/target/release',study.slice(3)),bin);
    return {dir,bin,relative,rebuilt};
}

async function testEditions(root, evidence, subjects, language, run) {
    const platform = call(root,'uname','-sm');
    assert.ok(['Darwin arm64','Linux x86_64'].includes(platform),platform);
    assert.ok(['rust','c3','wolframscript'].includes(language),'Choose rust, c3 or wolframscript');
    fs.mkdirSync(evidence,{recursive:true});
    await testCleanup();
    const browser = await chromium.launch({headless:false,timeout:45000});
    const attempts = [];
    try {
        const machine = {
            revision:call(root,'git','rev-parse','HEAD'),platform,
            os:process.platform==='darwin' ? call(root,'sw_vers','-productVersion') :
                fs.readFileSync('/etc/os-release','utf8').match(/^PRETTY_NAME=(.*)$/m)[1].replaceAll('"',''),
            // The staged runner received the checked binary and its revision
            // together, without the build runner's private Git directory.
            engine:process.env.KELVIN_STAGED_ENGINE || call(root,'git','-C','.upstream','rev-parse','HEAD'),
            calculator:digest(path.join(root,'.upstream/target/release/posim')),
            python:call(root,'python3','-V'),rust:call(root,'rustc','-V'),
            lab:call(root,'python3','-m','jupyterlab','--version'),
            browser:browser.version(),playwright:require('playwright-core/package.json').version,
            ffmpeg:call(root,'ffmpeg','-version').split('\n')[0],node:process.version
        };
        console.log(machine);
        for (const subject of subjects) {
            const project = subject+'/'+language;
            const label = subject+'-'+language;
            // Only a missed startup deadline or incomplete frame reports
            // qualify for another complete attempt. A wrong kernel name,
            // altered answer or a model mismatch must fail immediately.
            for (let attempt=1; attempt<=3; attempt++) {
                const local = prepare(root,project);
                const file = path.join(local.dir,'lesson.ipynb');
                const entry = {project,attempt,start:new Date().toISOString()};
                attempts.push(entry);
                try {
                    const initial = call(local.dir,local.bin,'check');
                    const first = await run(browser,project,machine,null,local);
                    // The desktop guide calls check (in run), execute and
                    // media on the saved copy before the second launch.
                    const fresh = call(local.dir,local.bin,'execute');
                    assert.ok(fresh.includes(first.replies+' posim outputs match the freshly executed notebook'));
                    assert.equal(digest(file),first.saved);
                    const model = call(local.dir,local.bin,'media');
                    assert.match(model,/96 frames, 16767 sites per frame/);
                    assert.match(model,/minima across 96 frames/);
                    first.guide = {reader:local.relative,initial,fresh};
                    await run(browser,project,machine,first,local);
                    assert.equal(digest(file),first.saved);
                    assert.equal(first.practice.shiftEnter,first.codeCells);
                    assert.equal(first.practice.restartAndRunAll,first.codeCells);
                    first.model = model;
                    if (local.rebuilt) first.buildRegister = digest(path.join(local.dir,'verification/SHA256SUMS'));
                    first.executable = digest(local.bin);
                    for (const item of first.media) {
                        const folder = item.encoded ? 'videos' :
                            ['comparison.png','profiles.png'].includes(item.name) ? 'graphs':'figures';
                        const asset = path.join(local.dir,folder,item.name);
                        assert.equal(digest(asset),item.sha256);
                        item.rgb = decode(asset,item.encoded || 1);
                    }
                    fs.copyFileSync(file,path.join(evidence,label+'-saved.ipynb'));
                    fs.writeFileSync(path.join(evidence,label+'.json'),JSON.stringify(first,null,2)+'\n');
                    entry.result='passed';
                    break;
                } catch(error) {
                    const incomplete = String(error).match(/Incomplete playback (\{.*\})/);
                    const startup = String(error).includes('waiting for initial posim idle state TimeoutError: page.waitForFunction:');
                    entry.result = incomplete ? 'incomplete playback' : startup ? 'initial idle timeout':'failed';
                    if (incomplete) entry.playback = JSON.parse(incomplete[1]);
                    if ((!incomplete && !startup) || attempt===3) throw error;
                    console.warn('Repeating',project,'after',entry.result);
                } finally {
                    entry.end=new Date().toISOString();
                    fs.writeFileSync(path.join(evidence,language+'-attempts.json'),JSON.stringify(attempts,null,2)+'\n');
                }
            }
        }
    } finally {
        await browser.close();
    }
}

module.exports = {testEditions};
