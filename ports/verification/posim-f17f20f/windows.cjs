// Additional Windows kernel check. Run one edition per invocation, from the
// repository root. Never clear or save an original file, even if it is clean.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const assert = require('node:assert/strict');
const {spawn, execFileSync} = require('node:child_process');
const {createHash} = require('node:crypto');
const {setTimeout: delay} = require('node:timers/promises');
const {chromium} = require('../../browser/node_modules/playwright-core');
const {waitFor, checkSave} = require('../../browser/lessons.cjs');
const {serverReady} = require('../../browser/readiness.cjs');

const root = path.resolve(__dirname, '../../..');
const edition = process.argv[2];
assert.equal(process.platform, 'win32');
const control = edition==='unavailable';
const switching = edition==='switch';
const temporary = !control && !switching && process.argv[3]==='--temporary';
const mode = control ? 'control' : temporary ? 'temporary' : 'registered';
assert.ok(control || switching || ['rust','c3','wolframscript'].includes(edition));
const studies = ['01-shallow-water','02-baroclinic-ocean','03-rotating-channel',
    '04-equatorial-topology','05-warming-climate','06-fjords-lakes'];
const start = Date.now();
const budget = 300000;
const read = p => JSON.parse(fs.readFileSync(p,'utf8'));
const sha = b => createHash('sha256').update(b).digest('hex');
const python = path.join(root,'.venv/Scripts/python.exe');
const engine = path.join(root,'.upstream/target/release/posim.exe');
const adapter = path.join(root,'.upstream/jupyter');
const run = (cmd,args) => execFileSync(cmd,args,{cwd:root,windowsHide:true,timeout:10000});
const git = (...args) => run('git',args).toString().trim();
const work = path.join(root,'tmp/posim-recheck');
fs.mkdirSync(work,{recursive:true});
const output = fs.mkdtempSync(path.join(work,mode+'-'+edition+'-'));
const log = path.join(output,'results.jsonl');
const record = item => fs.appendFileSync(log,JSON.stringify(item)+'\n');
const timestamp = () => new Date().toISOString();
const command = 'node ports/verification/posim-f17f20f/windows.cjs '+edition+(temporary?' --temporary':'');
record({command,purpose:control?'Check the kernel chooser on copies only. Save Python metadata without executing cells.':'Check each original against Git, run all cells in JupyterLab, verify the live kernel and every saved reply, then stop the server.',
        start:new Date(start).toISOString(),deadline:new Date(start+budget).toISOString()});
console.log(path.relative(root,log));
let active, browser, phase;
function stopServer() {
    if (active && active.exitCode === null && active.signalCode === null) {
        run('taskkill.exe',['/PID',String(active.pid),'/T','/F']);
    }
}
// A separate outer deadline covers the browser, Node and all their children.
const timer = setTimeout(() => {
    record({failure:'work deadline',phase,end:timestamp()});
    stopServer();
    process.exit(124);
},budget-(Date.now()-start));

async function lesson(study, revision) {
    const project = study+'/'+((control || switching) ? (study===studies[0]?'wolframscript':'rust') : edition);
    const relative = project+'/lesson.ipynb';
    const original = fs.readFileSync(path.join(root,relative));
    assert.ok(original.equals(run('git',['show',revision+':'+relative])));
    const reference = JSON.parse(original);
    assert.equal(reference.metadata.kernelspec.name,'posim');
    const base = path.join(output,study);
    const dir = path.join(base,'lesson');
    const file = path.join(dir,'lesson.ipynb');
    const config = path.join(base,'config');
    const runtime = path.join(base,'runtime');
    const kernels = path.join(base,'data/kernels/posim');
    for (const p of [dir,config,runtime,kernels]) fs.mkdirSync(p,{recursive:true});
    let input = original;
    if (switching) {
        // Only take input produced by our control, with its recorded fingerprint.
        const expected = fs.readFileSync(path.join(__dirname,'control.csv'),'utf8')
            .split(/\r?\n/).find(row=>row.startsWith('after-unavailable,'+project+',')).split(',')[9];
        const copies = fs.readdirSync(work).filter(n=>n.startsWith('control-unavailable-'))
            .map(n=>path.join(work,n,study,'lesson','lesson.ipynb')).filter(f=>fs.existsSync(f));
        input = copies.map(f=>fs.readFileSync(f)).find(b=>sha(b)===expected);
        assert.ok(input,'Run the unavailable control first with the recorded tool versions');
        assert.equal(JSON.parse(input).metadata.kernelspec.name,'python3');
    }
    fs.writeFileSync(file,input,{flag:'wx'});
    for (const sub of ['graphs','figures','videos']) {
        fs.cpSync(path.join(root,project,sub),path.join(dir,sub),{recursive:true});
    }
    // The launcher supplies the project kernel only to this process tree.
    // Use the same adapter and shutdown handling as the Windows publisher.
    if (temporary) fs.copyFileSync(path.join(root,'support/c3/kernel.json'),path.join(kernels,'kernel.json'));
    const env = {...process.env, JUPYTER_CONFIG_DIR:config,JUPYTER_PATH:path.join(base,'data'),
        JUPYTER_RUNTIME_DIR:runtime,JUPYTERLAB_SETTINGS_DIR:path.join(base,'settings'),
        IPYTHONDIR:path.join(base,'ipython'),POSIM_BIN:engine,PYTHONPATH:adapter,PYTHONUTF8:'1'};
    if (control) {
        // Keep this control reproducible even after a local installation.
        // The temporary configuration restricts discovery to python3.
        fs.writeFileSync(path.join(config,'jupyter_server_config.json'),
            JSON.stringify({KernelSpecManager:{allowed_kernelspecs:['python3']}}));
    }
    if (temporary) {
        for (const k of Object.keys(env)) if (k.toUpperCase()==='PATH') delete env[k];
        env.PATH=path.dirname(python)+path.delimiter+process.env.PATH;
    } else {
        // Test discovery through .venv itself without the project launchers.
        for (const k of Object.keys(env)) {
            if (['JUPYTER_PATH','POSIM_BIN','PYTHONPATH'].includes(k.toUpperCase())) delete env[k];
        }
    }
    const context = await browser.newContext({viewport:{width:1500,height:1040}});
    try {
        phase = project+' startup';
        const began = timestamp();
        active = spawn(python,['-m','jupyterlab','--no-browser','--ServerApp.ip=127.0.0.1',
            '--ServerApp.shutdown_no_activity_timeout=160','--LabApp.workspaces_dir='+path.join(base,'workspaces')],
            {cwd:dir,env,windowsHide:true,stdio:['ignore','ignore','pipe']});
        let failure = false;
        active.stderr.on('data', chunk => {
            if (/Fatal Python error|Exception ignored|Traceback \(most recent call last\)|^\[E /m.test(chunk.toString())) failure = true;
        });
        const server = await waitFor(async () => {
            assert.equal(active.exitCode,null);
            const info = fs.readdirSync(runtime).find(n=>/^jpserver-\d+\.json$/.test(n));
            if (!info) return false;
            let s;
            try { s=read(path.join(runtime,info)); } catch { return false; }
            assert.equal(path.resolve(s.root_dir).toLowerCase(),dir.toLowerCase());
            assert.ok(s.token && Number.isInteger(s.port));
            return await serverReady(s.port) && s;
        },'live server',30000);
        const address = 'http://127.0.0.1:'+server.port;
        const page = await context.newPage();
        page.setDefaultTimeout(22000);
        const menu = async (title,item) => {
            await page.locator('.lm-MenuBar-item').filter({hasText:new RegExp('^'+title+'$')}).first().click();
            await page.locator('.lm-Menu-itemLabel').filter({hasText:item}).first().click();
        };
        const idle = () => page.waitForFunction(()=>document.body.innerText.includes('posim (physical_object) | Idle'));
        phase = project+' opening';
        await page.goto(address+'/lab/tree/lesson.ipynb?token='+encodeURIComponent(server.token),{waitUntil:'domcontentloaded'});
        const title = page.locator('.jp-Notebook .jp-RenderedMarkdown h1').filter({hasText:study}).first();
        await title.waitFor({state:'visible'});
        if (control) {
            // Negative control only, on disposable files. Do not run any
            // lesson cells or touch the user's open JupyterLab sessions.
            phase = project+' kernel selection';
            const dialog = page.locator('.jp-Dialog').first();
            await waitFor(async()=>await dialog.isVisible() ||
                await page.evaluate(()=>document.body.innerText.includes('Python 3 (ipykernel) | Idle')),
                'selection dialog or automatic choice',20000);
            const prompted = await dialog.isVisible();
            const labels = [];
            if (prompted) {
                const select = dialog.locator('select').first();
                await select.waitFor({state:'visible'});
                labels.push(...await select.locator('option').evaluateAll(opts =>
                    opts.map(o=>({label:o.textContent.trim(),disabled:o.disabled,value:o.value}))));
                console.log('choices',JSON.stringify(labels.map(o=>[o.label,o.disabled])));
                const py = labels.find(o=>o.label.includes('Python 3') && !o.disabled);
                assert.ok(py);
                await select.selectOption({value:py.value});
                await dialog.locator('button.jp-mod-accept').click();
            }
            await page.waitForFunction(()=>document.body.innerText.includes('Python 3 (ipykernel) | Idle'));
            await title.click();
            await delay(950);
            phase = project+' saving in control';
            await menu('File',/^Save Notebook$/);
            await delay(1350);
            const actual = read(file);
            const available = await context.request.get(address+'/api/kernelspecs',{
                headers:{Authorization:'token '+server.token},maxRedirects:0});
            const offered = Object.keys((await available.json()).kernelspecs);
            await menu('File',/^Shut Down(?:…|\.\.\.)?$/);
            await page.locator('.jp-Dialog button').filter({hasText:/^Shut Down$/}).click();
            await waitFor(()=>active.exitCode!==null,'server exit',18000);
            assert.equal(active.exitCode,0);
            record({project,began,end:timestamp(),original:sha(original),saved:sha(fs.readFileSync(file)),
                    kernel:actual.metadata.kernelspec.name,offered,prompted,labels:labels.map(o=>[o.label,o.disabled])});
            return;
        }

        let change;
        if (switching) {
            phase = project+' changing kernel';
            await page.waitForFunction(()=>document.body.innerText.includes('Python 3 (ipykernel) | Idle'));
            await title.click();
            await page.locator('.lm-MenuBar-item').filter({hasText:/^Kernel$/}).first().click();
            const item = page.locator('.lm-Menu-itemLabel').filter({hasText:/^Change Kernel/}).first();
            const menuLabel = (await item.innerText()).trim();
            await item.click();
            const dialog=page.locator('.jp-Dialog').first();
            const select=dialog.locator('select').first();
            const choice=select.locator('option').filter({hasText:'posim (physical_object)'}).first();
            await choice.waitFor({state:'attached'});
            const label=(await choice.innerText()).trim();
            await select.selectOption({value:await choice.getAttribute('value')});
            const button=dialog.locator('button.jp-mod-accept');
            const confirm=(await button.innerText()).trim();
            change={from:'python3',input:sha(input),menuLabel,label,confirm};
            await button.click();
        }
        await idle();
        await title.click();
        await delay(500);
        phase = project+' clearing';
        await menu('Edit',/^Clear Outputs of All Cells$/);
        await menu('File',/^Save Notebook$/);
        await waitFor(()=>{
            try { return read(file).cells.filter(c=>c.cell_type==='code').every(c=>!c.outputs.length && c.execution_count===null); }
            catch { return false; }
        },'cleared results',10000);
        phase = project+' executing';
        await menu('Run',/^Run All Cells$/);
        await delay(1800);
        await idle();
        await menu('File',/^Save Notebook$/);
        const results = await waitFor(()=>{
            try { return checkSave(reference,read(file)); } catch { return false; }
        },'matching saved replies',12000);
        const choices = await context.request.get(address+'/api/kernelspecs',{
            headers:{Authorization:'token '+server.token},maxRedirects:0});
        const offered = Object.keys((await choices.json()).kernelspecs).sort();
        assert.ok(offered.includes('posim'));
        const sessions = await context.request.get(address+'/api/sessions',{
            headers:{Authorization:'token '+server.token},maxRedirects:0});
        assert.equal(sessions.status(),200);
        const live = (await sessions.json()).filter(s=>s.path==='lesson.ipynb');
        assert.equal(live.length,1);
        const {name,execution_state:state} = live[0].kernel;
        assert.equal(name,'posim');
        assert.equal(state,'idle');
        phase = project+' shutdown';
        await menu('File',/^Shut Down(?:…|\.\.\.)?$/);
        await page.locator('.jp-Dialog button').filter({hasText:/^Shut Down$/}).click();
        await waitFor(()=>active.exitCode!==null,'server exit',18000);
        assert.equal(active.exitCode,0);
        assert.equal(failure,false);
        const saved = fs.readFileSync(file);
        checkSave(reference,JSON.parse(saved));
        assert.equal(JSON.parse(saved).metadata.kernelspec.name,'posim');
        record({project,began,end:timestamp(),original:sha(original),saved:sha(saved),name,state,offered,change,
                cells:results.codeCells,replies:results.replies,shutdown:'clean'});
        console.log('PASS',project,name,results.codeCells,results.replies);
    } finally {
        stopServer();
        await context.close();
    }
}

async function main() {
    const revision = git('rev-parse','HEAD');
    browser = await chromium.launch({channel:'chrome',headless:true});
    try {
        record({revision,system:os.type(),arch:os.arch(),release:os.release(),node:process.version,
            chrome:browser.version(),engine:git('-C','.upstream','rev-parse','HEAD'),
            posim:sha(fs.readFileSync(engine)),python:run(python,['-V']).toString().trim(),
            lab:run(python,['-m','jupyterlab','--version']).toString().trim()});
        for (const study of ((control || switching) ? [studies[0],studies[2]] : studies)) await lesson(study,revision);
    } finally { await browser.close(); }
    record({end:timestamp(),result:'PASS'});
}
// Never print a Jupyter URL, launch credential, or browser trace.
main().catch(error=>{
    console.error('Failed',phase,error.name);
    record({end:timestamp(),phase,failure:error.name});
    process.exitCode=1;
}).finally(()=>clearTimeout(timer));
