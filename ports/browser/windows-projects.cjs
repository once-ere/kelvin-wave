// Windows browser regression for the C3 and WolframScript publishers.
// Pass --originals after the checkout to run the six Rust lessons instead.
// Run only on a disposable checkout. The interface clears and saves outputs.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const {spawn, execFileSync} = require('node:child_process');
const {createHash} = require('node:crypto');
const {setTimeout: sleep} = require('node:timers/promises');
const assert = require('node:assert/strict');
const {chromium} = require('playwright-core');
const {waitFor, checkSave, inspectMedia} = require('./lessons.cjs');

const root = path.resolve(process.argv[2] || '.');
const originals = process.argv[3] === '--originals';
const evidence = path.join(root,'support/target/windows-browser');
const sha = f => createHash('sha256').update(fs.readFileSync(f)).digest('hex');
const read = f => JSON.parse(fs.readFileSync(f,'utf8'));
const programs = {
    c3: 'C:\\Program Files\\CMake\\bin\\cmake.exe',
    wolfram: 'C:\\Program Files\\Wolfram Research\\WolframScript\\wolframscript.exe'
};
const lessons = ['01-shallow-water','02-baroclinic-ocean','03-rotating-channel',
    '04-equatorial-topology','05-warming-climate','06-fjords-lakes'];
const targets = originals ? lessons : lessons.flatMap(study => Object.keys(programs).map(lang => lang+'-'+study));
const command = (exe,args,cwd=root) => execFileSync(exe,args,{cwd,encoding:'utf8',windowsHide:true}).trim();

async function run(browser, project, machine) {
    const lang=originals ? 'rust' : project.split('-')[0];
    const study=originals ? project : project.slice(lang.length+1);
    const dir=originals ? path.join(root,project) : path.join(root,project,'build');
    const file=path.join(dir,'lesson.ipynb');
    // Read the original from Git before clearing a working copy. Comparing
    // the file to itself would silently permit clearing a student's edits.
    const reference=originals
        ? execFileSync('git',['show','HEAD:'+study+'/lesson.ipynb'],{cwd:root,windowsHide:true})
        : fs.readFileSync(path.join(root,study,'lesson.ipynb'));
    const digest=createHash('sha256').update(reference).digest('hex');
    const original=JSON.parse(reference.toString('utf8'));
    assert.equal(original.metadata.kernelspec.name,'posim');
    assert.equal(sha(file),digest,'Use a fresh copy. Never clear an edited notebook.');
    const rt=path.join(dir,originals ? 'target/jupyter/runtime' : 'jupyter/runtime');
    const records=()=>fs.existsSync(rt) ? fs.readdirSync(rt).filter(n=>/^jpserver-\d+\.json$/.test(n)) : [];
    assert.equal(records().length,0,'Close the previous server before testing');
    const config=fs.mkdtempSync(path.join(evidence,'config-'));
    for (const app of ['server','lab']) {
        fs.writeFileSync(path.join(config,'jupyter_'+app+'_config.json'), JSON.stringify({
            ServerApp:{ip:'127.0.0.1',open_browser:false,shutdown_no_activity_timeout:240}
        }));
    }
    // Launch the README command. A clean Chrome context is the only client.
    const args=originals ? ['run','--release','--locked','--','lab'] :
        lang==='c3' ? ['-DRUN=lab','-P','.\\'+project+'\\CMakeLists.txt'] :
        ['-script','.\\'+project+'\\main.wls','lab'];
    const env={...process.env,JUPYTER_CONFIG_DIR:config,JUPYTERLAB_SETTINGS_DIR:path.join(config,'settings')};
    delete env.KELVIN_REFERENCE;
    if(originals) env.PATH=path.join(root,'.venv','Scripts')+path.delimiter+process.env.PATH;
    const context=await browser.newContext({viewport:{width:1500,height:1040},deviceScaleFactor:1});
    const page=await context.newPage();
    page.setDefaultTimeout(24000);
    const child=spawn(originals ? 'cargo' : programs[lang],args,{
        cwd:originals ? dir : root,env,windowsHide:true,stdio:['ignore','pipe','pipe']
    });
    const closed=new Promise(resolve=>child.once('close',resolve));
    let log='',address,secret,stage;
    for (const stream of [child.stdout,child.stderr]) stream.on('data',v=>{log+=String(v);});
    const progress=s=>{stage=s; console.log(project,s);};
    const shot=s=>path.join(evidence,project+'-'+s+'.png');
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
            if(child.exitCode!==null) throw Error('Launcher exited with status '+child.exitCode);
            const name=records()[0];
            if(!name) return false;
            try{return read(path.join(rt,name));}catch{return false;}
        },'local runtime record',75000);
        assert.equal(path.resolve(server.root_dir).toLowerCase(),dir.toLowerCase());
        assert.ok(server.token && Number.isInteger(server.port));
        secret=server.token;
        address='http://127.0.0.1:'+server.port;
        progress('opening lesson.ipynb');
        await page.goto(address+'/lab/tree/lesson.ipynb?token='+encodeURIComponent(secret),{waitUntil:'domcontentloaded'});
        const heading=page.locator('.jp-Notebook .jp-RenderedMarkdown h1').filter({hasText:'Using this notebook · '+study}).first();
        const idle=()=>page.waitForFunction(()=>document.body.innerText.includes('posim (physical_object) | Idle'));
        await heading.waitFor({state:'visible'});
        await idle();
        await heading.click();
        await sleep(600);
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
        const counts=checkSave(original,saved);
        assert.equal(counts.codeCells,blank);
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
        console.log(project,counts.codeCells,'executed code cells,',counts.replies,'matching replies');
        await page.screenshot({path:shot('run')});
        progress('scrolling to the five images and two video controls');
        const media=await inspectMedia(page,dir,project,evidence);
        progress('File > Shut Down');
        await menu('File',/^Shut Down(?:…|\.\.\.)?$/);
        await page.locator('.jp-Dialog button').filter({hasText:/^Shut Down$/}).click();
        await waitFor(()=>child.exitCode!==null,'launcher shutdown',45000);
        assert.equal(await closed,0);
        if(!originals) assert.ok(log.includes('PASS '+study+': '+counts.replies+' replies'));
        assert.ok(!/Traceback \(most recent call last\)|Fatal Python error|Exception ignored|^\[E /m.test(log));
        assert.ok(!fs.readdirSync(rt).some(n=>/^(jpserver-|kernel-)/.test(n)));
        checkSave(original,read(file));
        const info={project,machine,...counts,kernel,media,shutdown:'clean',original:digest,saved:sha(file)};
        if(originals) {
            progress('checking the JupyterLab save with the Rust lesson');
            info.check=command('cargo',['run','--release','--locked','--','check'],dir);
            assert.ok(info.check.includes(counts.replies+' posim outputs match the saved notebook'));
            assert.match(info.check,/PASS +\d+ numerical comparisons and project file checks/);
            assert.equal(sha(file),info.saved);
        }
        fs.writeFileSync(path.join(evidence,project+'.json'),JSON.stringify(info,null,2)+'\n');
        console.log('PASS',project);
    } catch(error) {
        if(!page.isClosed() && stage!=='opening lesson.ipynb') await page.screenshot({path:shot('error')}).catch(()=>{});
        const detail=String(error).replaceAll(secret||'unused','[removed]').replace(/token=[^\s"']+/g,'token=[removed]');
        throw Error(project+' '+stage+' '+detail.slice(0,1300));
    } finally {
        await context.close();
        if(address && child.exitCode===null) {
            // Only this run's authenticated loopback server, on the failure path.
            await fetch(address+'/api/shutdown',{method:'POST',redirect:'error',
                headers:{Authorization:'token '+secret},signal:AbortSignal.timeout(4000)}).catch(()=>{});
        }
    }
}
async function main() {
    assert.equal(process.platform,'win32');
    assert.ok(process.argv[2] && path.resolve(__dirname,'../..').toLowerCase()!==root.toLowerCase(),
        'Give the separate disposable checkout as the first argument');
    const chosen=process.argv.slice(originals ? 4 : 3);
    const list=chosen.length ? chosen : targets;
    assert.ok(list.every(name=>targets.includes(name)));
    fs.mkdirSync(evidence,{recursive:true});
    const browser=await chromium.launch({channel:'chrome',headless:false,timeout:45000});
    try {
        const machine={revision:command('git',['rev-parse','HEAD']),browser:browser.version(),
            playwright:require('playwright-core/package.json').version,
            lab:command(path.join(root,'.venv/Scripts/python.exe'),['-m','jupyterlab','--version'])};
        console.log(machine);
        for (const project of list) await run(browser,project,machine);
    } finally {await browser.close();}
}
main().catch(error=>{console.error(error.message);process.exitCode=1;});
