// Browser regression for Rust, C3 and WolframScript. The Windows
// launchers and the native Unix reader exercise the same browser actions.
// On macOS and Linux use: node ports/browser/windows-projects.cjs . --native EDITION
// The Sandbox manual also accepts --manual 01-shallow-water/rust.
// Pass --originals after the checkout to run the six Rust lessons instead.
// For a local desktop build, add --reopen after the optional --originals.
// A second server must display the saved result. The keyboard and kernel
// restart exercises then run on a separate copy in that server.
// --manual PROJECT exercises the printed Windows commands for a fresh build.
// --fallback PROJECT tests the local HTML launch file after a successful run.
// --practice PROJECT also checks Shift+Enter and kernel restart on a copy.
// Add --sandbox for the test guest. Add --published only for a Wolfram
// publication imported from a separately licensed computer.
// --current-shell coordinates the first launch with the PowerShell
// window that performed the installation. See current-shell.ps1.
// Run only on a disposable checkout. The interface clears and saves outputs.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const {pathToFileURL} = require('node:url');
const {spawn, execFileSync} = require('node:child_process');
const {createHash} = require('node:crypto');
const {setTimeout: sleep} = require('node:timers/promises');
const assert = require('node:assert/strict');
const {chromium} = require('playwright-core');
const {waitFor, checkSave, inspectMedia} = require('./lessons.cjs');
const {serverReady} = require('./readiness.cjs');

const root = path.resolve(process.argv[2] || '.');
const practice = process.argv[3] === '--practice';
const fallback = practice || process.argv[3] === '--fallback';
const manual = fallback || process.argv[3] === '--manual';
const native = process.argv[3] === '--native';
const desktopReopen = native || process.argv.includes('--reopen');
const sandbox = process.argv.includes('--sandbox');
const published = process.argv.includes('--published');
const currentShell = process.argv.includes('--current-shell');
const originals = process.argv[3] === '--originals' ||
    (manual && sandbox && process.argv[4]?.endsWith('/rust'));
const evidence = path.join(root,'support/target',native?'native-browser':'windows-browser');
const sha = f => createHash('sha256').update(fs.readFileSync(f)).digest('hex');
const read = f => JSON.parse(fs.readFileSync(f,'utf8'));
const programs = {
    c3: 'C:\\Program Files\\CMake\\bin\\cmake.exe',
    wolframscript: 'C:\\Program Files\\Wolfram Research\\WolframScript\\wolframscript.exe'
};
const lessons = ['01-shallow-water','02-baroclinic-ocean','03-rotating-channel',
    '04-equatorial-topology','05-warming-climate','06-fjords-lakes'];
const targets = lessons.flatMap(study => (originals ? ['rust'] : Object.keys(programs)).map(lang => study+'/'+lang));
const command = (exe,args,cwd=root) => execFileSync(exe,args,{cwd,encoding:'utf8',windowsHide:true}).trim();

// Recreate the guest's tool paths in the second PowerShell process.
// The Windows SDK packages were installed separately from MSVC.
const sandboxPaths=String.raw`
$apps = "$env:LOCALAPPDATA\Microsoft"
$env:Path = "$apps\WindowsApps;$apps\WinGet\Links;C:\Program Files\Git\cmd;$env:Path"
$env:Path = "$HOME\.cargo\bin;$env:Path"
$binFF = "$env:LOCALAPPDATA\Programs\ffmpeg\ffmpeg-9.1-full_build\bin"
if (Test-Path $binFF) { $env:Path = "$binFF;$env:Path" }
$tools = 'C:\VS\VC\Auxiliary\Build\Microsoft.VCToolsVersion.default.txt'
$ver = (Get-Content $tools -Raw).Trim()
$vc = "C:\VS\VC\Tools\MSVC\$ver"
$bin = "$vc\bin\Hostx64\x64"
$kit = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.x64.10.0.26100.9457\c'
$inc = 'C:\tools\sdk\Microsoft.Windows.SDK.CPP.10.0.26100.9457\c\Include\10.0.26100.0'
$env:Path = "$bin;$env:Path"
$env:LIB = "$vc\lib\x64;$kit\ucrt\x64;$kit\um\x64"
$env:INCLUDE = "$vc\include;$inc\ucrt;$inc\shared;$inc\um;$inc\winrt"
$env:VCINSTALLDIR = 'C:\VS\VC\'
$env:VCToolsInstallDir = "$vc\"
$env:VSCMD_ARG_TGT_ARCH = 'x64'
$env:CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER = "$bin\link.exe"
$link = "$bin\link.exe"
(Get-AuthenticodeSignature $link).Status
Test-Path "$kit\um\x64\kernel32.lib"
Test-Path "$kit\ucrt\x64\ucrt.lib"
Test-Path "$vc\lib\x64\libcmt.lib"
$env:RUSTUP_TOOLCHAIN = 'stable-x86_64-pc-windows-msvc'
`.trim().split(/\r?\n/);

// Use only known project names, never execute instructions scraped from a
// document. The test compares these fixed commands to the printed manual.
function manualLauncher(project,config,reopen) {
    const c3=project.endsWith('/c3');
    const folder='Kelvin'+(originals?'':c3?'C':'W')+project.slice(0,2);
    assert.equal(root.toLowerCase(),path.join(process.env.USERPROFILE,folder).toLowerCase());
    if(originals) {
        // The first launch uses the student's PowerShell session. After
        // shutdown the last PDF page has to work in a new PowerShell.
        assert.ok(currentShell || reopen, 'Start the Rust test with current-shell.ps1');
        if(!reopen) return [];
        const lines=["$ErrorActionPreference = 'Stop'", ...sandboxPaths,
            'Set-Location "$HOME\\'+folder+'"',
            '$env:Path = "$PWD\\.venv\\Scripts;$env:Path"',
            'Set-Location '+project, 'cargo run --release --locked -- lab',
            "if ($LASTEXITCODE) { throw 'Launcher failed' }"];
        const file=path.join(config,'lesson.ps1');
        fs.writeFileSync(file,lines.join('\r\n')+'\r\n');
        return ['-NoProfile','-NonInteractive','-ExecutionPolicy','RemoteSigned','-File',file];
    }
    const tool=c3||published?'$cm':'$ws';
    const setup=tool+" = '"+programs[c3||published?'c3':'wolframscript']+"'";
    const transferred=a=>'& $cm "-DPROJECT=$project" -DACTION='+a+' -P .\\support\\windows\\Published.cmake';
    const action=a=>c3 ? "& $cm '-DRUN="+a+"' -P \"$project\\CMakeLists.txt\"" :
        '& $ws -script "$project\\main.wls" '+a;
    const lines=[
        "$ErrorActionPreference = 'Stop'",
        ...(sandbox && reopen ? sandboxPaths : []),
        'Set-Location "$HOME\\'+folder+'"',
        '$env:Path = "$PWD\\.venv\\Scripts;$env:Path"',
        setup,
        "$project = '"+(published?'':'.\\')+project+"'",
    ];
    if(!c3 && !reopen && !published) lines.push("$cm = '"+programs.c3+"'");
    lines.push(published?transferred('lab'):action('lab'),"if ($LASTEXITCODE) { throw 'Launcher failed' }");
    // After File > Shut Down the prompt returns in the same window. Verify
    // the copy just saved there, then open a second PowerShell for step 19.
    if(!reopen && published) lines.push(transferred('check'),"if ($LASTEXITCODE) { throw 'Publication check failed' }");
    if(!reopen && !published) lines.push(
        "$check = '.\\support\\verification\\c3-wolfram\\Verify.cmake'",
        '& $cm "-DPROJECT='+project+'" -P $check',
        "if ($LASTEXITCODE) { throw 'Saved lesson check failed' }",
        action('media-built'),
        "if ($LASTEXITCODE) { throw 'Media check failed' }"
    );
    if(sandbox && !reopen) lines.push(
        'git rev-parse HEAD',
        'git -C .upstream rev-parse HEAD',
        'Get-Content "$project\\build\\verification\\comparisons.csv"'
    );
    const file=path.join(config,'lesson.ps1');
    fs.writeFileSync(file,lines.join('\r\n')+'\r\n');
    return ['-NoProfile','-NonInteractive',...(sandbox?['-ExecutionPolicy','RemoteSigned']:[]),'-File',file];
}

async function checkReopened(page,answer) {
    // Notebook virtualization means distant results enter the page only
    // when the user scrolls to their cells.
    await page.mouse.move(870,510);
    await page.mouse.wheel(0,-80000);
    await sleep(500);
    for(let i=0;i<105;i++) {
        const shown=await page.locator('.jp-Notebook .jp-OutputArea-output').allTextContents();
        if(shown.some(s=>s.trim()===answer.trim())) return;
        await page.mouse.wheel(0,550);
        await sleep(170);
    }
    throw Error('The saved final answer was not visible on reopening');
}

// Use a new sibling of lesson.ipynb so the optional exercise can save its
// own outputs without replacing the student's answers or breaking media links.
async function practiceCells(page,address,dir,original,menu,save,progress,evidenceName,cleanup) {
    const filename='practice-'+require('node:crypto').randomUUID()+'.ipynb';
    const copy=path.join(dir,filename);
    const codes=original.cells.filter(c=>c.cell_type==='code');
    const exercise=read(path.join(dir,'lesson.ipynb'));
    for(const cell of exercise.cells) if(cell.cell_type==='code'){
        cell.execution_count=null;
        cell.outputs=[];
    }
    fs.writeFileSync(copy,JSON.stringify(exercise),{flag:'wx'});
    try {
        progress('opening a separate copy for the optional keyboard exercise');
        await page.goto(address+'/lab/tree/'+filename,{waitUntil:'domcontentloaded'});
        const active=page.locator('.jp-Notebook:visible').first();
        const idle=()=>page.waitForFunction(()=>document.body.innerText.includes('posim (physical_object) | Idle'));
        await active.locator('h1').first().waitFor({state:'visible'});
        await idle();
        await active.locator('h1').first().click();
        await sleep(900);
        for(const [index,cell] of codes.entries()){
            progress('Shift+Enter on cell '+(index+1));
            const source=Array.isArray(cell.source)?cell.source.join(''):cell.source;
            const editor=active.locator('.jp-CodeCell .jp-InputArea-editor').filter({hasText:source.split('\n')[0].slice(0,30)}).first();
            for(let n=0;n<120 && !(await editor.count());n++){
                await page.mouse.move(900,610);
                await page.mouse.wheel(0,440);
                await sleep(145);
            }
            // After a scroll, JupyterLab replaces distant cells in the page.
            // Centre the editor and confirm the selected cell before typing.
            await editor.evaluate(el=>el.scrollIntoView({block:'center'}));
            await sleep(450);
            await editor.click({timeout:4000});
            await waitFor(()=>editor.evaluate(el=>el.closest('.jp-CodeCell').classList.contains('jp-mod-active')),
                'selected code cell',5000);
            await page.keyboard.press('Shift+Enter');
            await waitFor(()=>editor.evaluate(el=>el.closest('.jp-CodeCell').querySelectorAll('.jp-OutputArea-output').length)
                .then(n=>n===cell.outputs.length),'visible results of cell '+(index+1),12000);
            await idle();
            await save();
            await waitFor(()=>{try{const c=read(copy).cells.filter(c=>c.cell_type==='code')[index];return c.execution_count===index+1 && c.outputs.length===cell.outputs.length;}catch{return false;}},
                'one-cell execution',14000);
        }
        checkSave(original,read(copy));
        progress('Kernel > Restart Kernel and Run All Cells');
        await menu('Edit',/^Clear Outputs of All Cells$/);
        await save();
        await waitFor(()=>{try{return read(copy).cells.filter(c=>c.cell_type==='code').every(c=>!c.outputs.length && c.execution_count===null);}catch{return false;}},
            'empty practice document',15000);
        await menu('Kernel',/^Restart Kernel and Run All Cells(?:…|\.\.\.)?$/);
        await page.locator('.jp-Dialog button.jp-mod-accept').click({timeout:6000});
        await sleep(3000);
        await idle();
        await save();
        await waitFor(()=>{try{return checkSave(original,read(copy));}catch{return false;}},'restart and run',18000);
        fs.copyFileSync(copy,evidenceName);
        return {shiftEnter:codes.length,restartAndRunAll:codes.length};
    } finally {
        // Do not remove a notebook while a live server can still autosave
        // it. The caller owns only this exclusively created practice file.
        cleanup.push(copy);
    }
}

// Never dump the server log. It can contain signed launch URLs, tokens or
// local paths. Report exception classes and the last few library frames,
// with no directories, message text, argument values or notebook source.
function checkServerLog(log) {
    const markers = [
        ['Python traceback', /Traceback \(most recent call last\)/],
        ['fatal Python error', /Fatal Python error/],
        ['ignored exception', /Exception ignored/],
        ['Jupyter error log', /^\[E /m]
    ];
    const failures = markers.filter(([,pattern])=>pattern.test(log)).map(([name])=>name);
    if (failures.length) {
        const classes = [...log.matchAll(/^([A-Za-z][\w.]*(?:Error|Exception)):/gm)].map(m=>m[1]);
        const frames = [...log.matchAll(/^\s*File "[^"\r\n]*[\\/]([\w]+\.py)", line (\d+), in (\w+)\s*$/gm)]
            .slice(-6).map(m=>m[1]+':'+m[2]+' '+m[3]);
        throw Error('Server log failed checks ('+[...new Set([...failures,...classes,...frames])].join(', ')+')');
    }
}

async function run(browser, project, machine, previous=null, local=null) {
    const [study,lang]=project.split('/');
    // Keep evidence names flat while the lesson folders follow the subject.
    const label=study+'-'+lang;
    const dir=native ? local.dir : originals ? path.join(root,project) : path.join(root,project,'build');
    const file=path.join(dir,'lesson.ipynb');
    // Read the original from Git before clearing a working copy. Comparing
    // the file to itself would silently permit clearing a student's edits.
    // The Rust copy in this checkout may already have been saved in Lab.
    // Compare the publication to both committed notebooks before editing it.
    const committed=folder=>execFileSync('git',['show','HEAD:'+folder+'/lesson.ipynb'],{cwd:root,windowsHide:true});
    const reference=committed(project);
    if (!originals) assert.ok(reference.equals(committed(study+'/rust')), 'Publication differs from Rust reference');
    const digest=createHash('sha256').update(reference).digest('hex');
    const original=JSON.parse(reference.toString('utf8'));
    assert.equal(original.metadata.kernelspec.name,'posim');
    assert.equal(sha(file),previous ? previous.saved : digest,'Use a fresh copy. Never clear an edited notebook.');
    const rt=path.join(dir,originals || native ? 'target/jupyter/runtime' : 'jupyter/runtime');
    const records=()=>fs.existsSync(rt) ? fs.readdirSync(rt).filter(n=>/^jpserver-\d+\.json$/.test(n)) : [];
    assert.equal(records().length,0,'Close the previous server before testing');
    const config=fs.mkdtempSync(path.join(evidence,'config-'));
    for (const app of ['server','lab']) {
        fs.writeFileSync(path.join(config,'jupyter_'+app+'_config.json'), JSON.stringify({
            ServerApp:{ip:'127.0.0.1',open_browser:false,shutdown_no_activity_timeout:240}
        }));
    }
    // Use a fresh browser context as the only client of this server.
    const args=native ? ['lab'] : manual ? manualLauncher(project,config,Boolean(previous)) :
        originals ? ['run','--release','--locked','--','lab'] :
        lang==='c3' ? ['-DRUN=lab','-P','.\\'+project+'\\CMakeLists.txt'] :
        ['-script','.\\'+project+'\\main.wls','lab'];
    const env={...process.env,JUPYTER_CONFIG_DIR:config,JUPYTERLAB_SETTINGS_DIR:path.join(config,'settings')};
    delete env.KELVIN_REFERENCE;
    if(originals) env.PATH=path.join(root,'.venv','Scripts')+path.delimiter+process.env.PATH;
    const context=await browser.newContext({viewport:{width:1500,height:1040},deviceScaleFactor:1});
    const page=await context.newPage();
    page.setDefaultTimeout(24000);
    // A new console in the guest does not inherit the student's temporary
    // build settings. Do not let those settings hide a missing reopen line.
    if (sandbox && previous && process.env.KELVIN_INITIAL_PATH) {
        for (const name of Object.keys(env)) {
            if (/^(LIB|INCLUDE|VCINSTALLDIR|VCToolsInstallDir|VSCMD_ARG_TGT_ARCH|CARGO_TARGET_X86_64_PC_WINDOWS_MSVC_LINKER|RUSTUP_TOOLCHAIN|POSIM_BIN|PYTHONPATH)$/i.test(name))
                delete env[name];
            if (name.toUpperCase()==='PATH') env[name]=process.env.KELVIN_INITIAL_PATH;
        }
    }
    const attached=currentShell && !previous;
    const child=attached ? null : spawn(native ? local.bin : manual ? 'powershell.exe' : originals ? 'cargo' : programs[lang],args,{
        cwd:originals || native ? dir : root,env,detached:native,windowsHide:true,stdio:['ignore','pipe','pipe']
    });
    const closed=child && new Promise(resolve=>child.once('close',resolve));
    const cleanup=[];
    let log='',address,secret,stage;
    if(child) {
        for (const stream of [child.stdout,child.stderr]) stream.on('data',v=>{log+=String(v);});
    } else {
        // Signal only a directory name. No executable command or private
        // server URL is sent to the caller.
        fs.writeFileSync(path.join(config,'ready'),project,{flag:'wx'});
    }
    const progress=s=>{stage=s; console.log(project,s);};
    const shot=s=>path.join(evidence,label+(fallback ? '-fallback-' : previous ? '-reopen-' : '-')+s+'.png');
    const save=()=>menu('File',/^Save Notebook$/);
    async function menu(title,pattern) {
        await page.locator('.lm-MenuBar-item').filter({hasText:new RegExp('^'+title+'$')}).first().click();
        const labels=page.locator('.lm-Menu-itemLabel');
        const item=labels.filter({hasText:pattern}).first();
        await item.waitFor({state:'visible',timeout:5000}).catch(async()=>{
            throw Error('Cannot find '+pattern+' in '+title+': '+(await labels.allInnerTexts()).join(', '));
        });
        await item.click();
    }
    try {
        progress('starting local JupyterLab');
        const server=await waitFor(()=>{
            if(child && child.exitCode!==null) throw Error('Launcher exited with status '+child.exitCode);
            if(attached && fs.existsSync(path.join(config,'complete'))) throw Error('First server exited before opening');
            const name=records()[0];
            if(!name) return false;
            try{return read(path.join(rt,name));}catch{return false;}
        },'local runtime record',75000);
        // macOS can spell the same temporary directory as /var/... or
        // /private/var/.... Resolve links on both sides before sending
        // the token, and preserve case on case-sensitive file systems.
        if (native) assert.equal(fs.realpathSync(server.root_dir),fs.realpathSync(dir));
        else assert.equal(path.resolve(server.root_dir).toLowerCase(),dir.toLowerCase());
        assert.ok(server.token && Number.isInteger(server.port));
        secret=server.token;
        address='http://127.0.0.1:'+server.port;
        progress('waiting for the Jupyter server to accept requests');
        await waitFor(()=>{
            if(child && child.exitCode!==null) throw Error('Launcher exited before serving Jupyter');
            return serverReady(server.port);
        },'Jupyter version endpoint',15000);
        progress('opening lesson.ipynb');
        if(fallback || attached) {
            // Open the file for this server only. Never print or copy its private URL.
            assert.ok(Number.isInteger(server.pid));
            const html=path.join(rt,'jpserver-file-to-run-'+server.pid+'-open.html');
            await waitFor(()=>fs.existsSync(html) && fs.readFileSync(html,'utf8').includes('</html>'),
                'Jupyter file for the selected notebook',15000);
            await page.goto(pathToFileURL(html).href,{waitUntil:'domcontentloaded'});
            await page.waitForURL(u=>u.origin===address && u.pathname==='/lab/tree/lesson.ipynb');
        } else {
            await page.goto(address+'/lab/tree/lesson.ipynb?token='+encodeURIComponent(secret),{waitUntil:'domcontentloaded'});
        }
        const heading=page.locator('.jp-Notebook .jp-RenderedMarkdown h1').filter({hasText:'Using this notebook · '+study}).first();
        const idle=options=>page.waitForFunction(
            ()=>document.body.innerText.includes('posim (physical_object) | Idle'),null,options);
        await heading.waitFor({state:'visible'});
        // The first kernel start launches both a Python adapter and posim.
        // Allow the same interval as server startup. Keep the usual timeout
        // for running cells once the kernel has reported that it is ready.
        if(native) progress('waiting for initial posim idle state');
        await idle(native ? {timeout:75000} : undefined);
        await heading.click();
        await sleep(600);
        let counts;
        if(previous) {
            progress('verifying the saved answer after reopening');
            counts=checkSave(original,read(file));
            await checkReopened(page,counts.last);
        } else {
            progress('clearing previous results in the Edit menu');
            await menu('Edit',/^Clear Outputs of All Cells$/);
            await save();
            const blank=await waitFor(()=>{
                try {
                    const cells=read(file).cells.filter(c=>c.cell_type==='code');
                    return cells.length && cells.every(c=>!c.outputs.length && c.execution_count===null) && cells.length;
                }catch{return false;}
            },'saved empty outputs',15000);
            progress('Run > Run All Cells');
            await menu('Run',/^Run All Cells$/);
            await sleep(2000);
            await idle();
            await save();
            const saved=await waitFor(()=>{
                try {
                    const b=read(file);
                    return b.cells.filter(c=>c.cell_type==='code').every(c=>c.execution_count!==null) && b;
                }catch{return false;}
            },'freshly saved outputs',18000);
            counts=checkSave(original,saved);
            assert.equal(counts.codeCells,blank);
        }
        // Verify the live session, independently of the saved kernel name
        // and the notebook's visible status bar. Never record session IDs.
        const response=await context.request.get(address+'/api/sessions',{
            headers:{Authorization:'token '+secret},maxRedirects:0
        });
        assert.equal(response.status(),200);
        const sessions=(await response.json()).filter(s=>s.path==='lesson.ipynb');
        assert.equal(sessions.length,1);
        const kernel=sessions[0].kernel.name;
        assert.equal(kernel,'posim');
        assert.equal(sessions[0].kernel.execution_state,'idle');
        console.log(project,previous?'reopened':'ran',counts.codeCells,'code cells,',counts.replies,'matching replies');
        await page.screenshot({path:shot('run')});
        let media=[];
        if(!previous) {
            progress('scrolling to the five images and two video controls');
            media=await inspectMedia(page,dir,label,evidence);
            if(manual) await save();
        }
        if(practice || (desktopReopen && previous)) previous.practice=await practiceCells(page,address,dir,original,menu,save,progress,
            path.join(evidence,label+'-practice.ipynb'),cleanup);
        progress('File > Shut Down');
        await menu('File',/^Shut Down(?:…|\.\.\.)?$/);
        await page.locator('.jp-Dialog button').filter({hasText:/^Shut Down$/}).click();
        if(attached) {
            await waitFor(()=>fs.existsSync(path.join(config,'complete')),'PowerShell verification',150000);
            assert.equal(fs.readFileSync(path.join(config,'complete'),'utf8').trim(),'0');
            log=fs.readFileSync(path.join(config,'verification.txt'),'utf8');
        } else {
            await waitFor(()=>child.exitCode!==null,'launcher shutdown',manual ? 150000 : 45000);
            assert.equal(await closed,0);
        }
        if(native) assert.match(log,/shutdown request/);
        else if(published) assert.ok(log.includes('PASS published lesson '+study+' closed'));
        else if(!originals) assert.ok(log.includes('PASS '+study+': '+counts.replies+' replies'));
        if(sandbox && previous) {
            // On the final page of each Sandbox procedure the new shell
            // must verify the linker signature and all three libraries.
            assert.match(log,/^Valid\s+True\s+True\s+True\s*$/m,'Expected a valid linker and three library files');
            console.log(project,'reopen linker Valid, library checks True True True');
        }
        checkServerLog(log);
        assert.ok(!fs.readdirSync(rt).some(n=>/^(jpserver-|kernel-)/.test(n)));
        for (const temporary of cleanup) fs.unlinkSync(temporary);
        checkSave(original,read(file));
        const info={project,machine,...counts,kernel,media,shutdown:'clean',original:digest,saved:sha(file)};
        if(originals || native) {
            progress('checking the JupyterLab save with the Rust lesson');
            info.check=native ? command(local.bin,['check'],dir) :
                command('cargo',['run','--release','--locked','--','check'],dir);
            assert.ok(info.check.includes(counts.replies+' posim outputs match the saved notebook'));
            assert.match(info.check,/PASS +\d+ numerical comparisons and project file checks/);
            assert.equal(sha(file),info.saved);
        }
        if(manual && !previous && originals) {
            // The observer records the exact post-shutdown commands in
            // the same shell that launched the Rust lesson.
            assert.ok(log.includes(counts.replies+' posim outputs match the saved notebook'));
            assert.ok(log.includes(counts.replies+' posim outputs match the freshly executed notebook'));
            assert.ok(log.includes('96 frames, 16767 sites per frame'));
            assert.ok(log.includes('minima across 96 frames'));
            // Matching just the last output number misses character encoding
            // errors in earlier function definitions. Check the entire script.
            const transcript=fs.readFileSync(path.join(dir,'verification','transcript.txt'),'utf8')
                .replaceAll('\r','').trim();
            assert.ok(transcript.includes('Out['+counts.replies+']'));
            assert.ok(log.replaceAll('\r','').includes(transcript),'Terminal transcript differs from posim');
            info.verifiedAfterSave=true;
            info.publication='checked-in Rust lesson with guest build';
        }
        if(manual && !previous && !originals) {
            assert.ok(log.includes('PASS '+lang+' '+study+' including the canonical notebook and 192 frames'));
            assert.ok(log.includes('96 frames, 16767 sites each') && log.includes('96 frames, minimum hits'));
            info.verifiedAfterSave=true;
            if(sandbox) {
                assert.ok(log.includes(machine.revision));
                assert.ok(log.includes('266393f94aeae2f2bdc30c1062e0d3b69052a5ae'));
                assert.ok(log.includes('absolute_difference'));
                info.publication=published?'imported Wolfram publication':'built in Sandbox';
            }
        }
        if(previous) {
            assert.equal(info.saved,previous.saved,'The second launch changed the saved notebook');
            previous[fallback?'fallback':'reopened']={kernel,shutdown:info.shutdown,replies:counts.replies,visibleLast:counts.last,saved:info.saved};
        }
        fs.writeFileSync(path.join(evidence,label+'.json'),JSON.stringify(previous||info,null,2)+'\n');
        console.log('PASS',project,previous?'reopened':'checked');
        return info;
    } catch(error) {
        if(!page.isClosed() && stage!=='opening lesson.ipynb') await page.screenshot({path:shot('error')}).catch(()=>{});
        const detail=String(error).replaceAll(secret||'unused','[removed]').replace(/token=[^\s"']+/g,'token=[removed]');
        throw Error(project+' '+stage+' '+detail.slice(0,1300));
    } finally {
        await context.close();
        const stillRunning = child ? child.exitCode===null : !fs.existsSync(path.join(config,'complete'));
        if(address && stillRunning) {
            // Only this run's authenticated loopback server, on the failure path.
            await fetch(address+'/api/shutdown',{method:'POST',redirect:'error',
                headers:{Authorization:'token '+secret},signal:AbortSignal.timeout(4000)}).catch(()=>{});
        }
        if(native && stillRunning) await require('./lessons.cjs').stopFailedServer(child,closed);
    }
}
async function main() {
    if(native) {
        const selected=process.argv.length > 5 ? process.argv.slice(5) : lessons;
        assert.ok(selected.every(name=>lessons.includes(name)) && new Set(selected).size===selected.length);
        return require('./native.cjs').testEditions(root,evidence,selected,process.argv[4],run);
    }
    assert.equal(process.platform,'win32');
    assert.ok(process.argv[2] && path.resolve(__dirname,'../..').toLowerCase()!==root.toLowerCase(),
        'Give the separate disposable checkout as the first argument');
    const chosen=process.argv.slice(originals || manual ? 4 : 3).filter(x=>!['--sandbox','--published','--current-shell','--reopen'].includes(x));
    if(desktopReopen) assert.ok(!manual && !sandbox, 'Use --reopen with a local desktop build');
    if(currentShell) assert.ok(sandbox && manual && !fallback && process.env.KELVIN_INITIAL_PATH,
        'Use current-shell.ps1 in a fresh Sandbox manual checkout');
    const list=chosen.length ? chosen : targets;
    assert.ok(list.every(name=>targets.includes(name)));
    if(manual) assert.equal(list.length,1,'Use --manual with one project in its own fresh manual checkout');
    if(sandbox) assert.ok(manual && process.env.USERNAME==='WDAGUtilityAccount','Sandbox account required');
    if(published) assert.ok(manual && list[0].endsWith('/wolframscript'),'Expected a published Wolfram lesson');
    fs.mkdirSync(evidence,{recursive:true});
    const browser=await chromium.launch({channel:manual?'msedge':'chrome',headless:false,timeout:45000});
    try {
        const machine={revision:command('git',['rev-parse','HEAD']),browser:browser.version(),
            playwright:require('playwright-core/package.json').version,
            lab:command(path.join(root,'.venv/Scripts/python.exe'),['-m','jupyterlab','--version'])};
        console.log(machine);
        for (const project of list) {
            if(fallback) {
                const prior=read(path.join(evidence,project.replace('/','-')+'.json'));
                assert.ok(prior.verifiedAfterSave && prior.reopened?.saved===prior.saved);
                assert.deepEqual(prior.machine,machine);
                await run(browser,project,machine,prior);
                continue;
            }
            const first=await run(browser,project,machine);
            if(manual || desktopReopen) await run(browser,project,machine,first);
        }
    } finally {await browser.close();}
}
main().catch(error=>{console.error(error.message);process.exitCode=1;});
