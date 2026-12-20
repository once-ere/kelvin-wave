// From the repository root, run node ports/browser/printed-lessons.cjs
// to check the published examples. Add --saved to read the local
// notebooks after following the PDF. No command taken from the book is run.
// --sandbox selects the 13-page Sandbox procedures and checks each ZIP.
// --originals selects the six Rust procedures for the local Windows
// computer. Add --sandbox for the six 11-page Rust guest procedures.
'use strict';
const assert = require('node:assert/strict');
const {execFileSync} = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const {createHash} = require('node:crypto');
// A maintainer can copy the Kelvin01, KelvinC01 and KelvinW01 trees etc. to
// one directory. Keep the real user profile for pdftotext and its fonts.
const home = process.env.KELVIN_SAVED_ROOT || require('node:os').homedir();
const read = file => fs.readFileSync(file,'utf8').replaceAll('\r','');
const text = value => Array.isArray(value) ? value.join('') : value;
const saved = process.argv.includes('--saved');
const sandbox = process.argv.includes('--sandbox');
const rust = process.argv.includes('--originals');
const start = rust ? (sandbox ? 110 : 2) : sandbox ? 262 : 177;
const size = rust ? (sandbox ? 11 : 6) : sandbox ? 13 : 7;
// Each six-page Windows desktop Rust procedure is followed by the six
// macOS pages and six Ubuntu pages for the same lesson.
const stride = rust && !sandbox ? 18 : size;
const count = rust ? 6 : 12;
const platform = sandbox ? 'Windows Sandbox' : 'Windows 11';
const sections = read('instructions.md').split('<a id="sandbox-publications"></a>');
const sources = read('instructions.tex').split('\\pdfbookmark[0]{Sandbox / C3 and published Wolfram lessons}');
const md = rust ? sections[0].split('## Windows 11 lessons built with C3')[0]
    .split(/^## /m).filter(s=>s.split('\n')[0].endsWith(' on '+platform)) :
    sandbox ? sections[1].split(/^<a id="box\d\d[CW]"><\/a>/gm).slice(1) :
    sections[0].split(/^## (?=0\d .* with (?:C3|WolframScript)$)/gm).slice(1);
const tex = rust ? sources[0].split('\\pdfbookmark[0]{Windows 11 / C3 and WolframScript}')[0]
    .split(/^\\route/m).filter(s=>s.split('\n')[0].includes('}{'+platform+'}{')) :
    sandbox ? sources[1].split(/^\\route(?=\{\d\d\}\{[^}]+\}\{Sandbox \/ )/gm).slice(1) :
    sources[0].split(/^\\route(?=\{\d\d\}\{[^}]+\}\{Windows 11 \/ (?:C3|WolframScript)\})/gm).slice(1);
const pages = execFileSync('pdftotext',['-layout','-f',String(start),'-l',String(start+(count-1)*stride+size-1),'instructions.pdf','-'],
    {encoding:'utf8',windowsHide:true,maxBuffer:4*1024*1024}).replaceAll('\r','').split('\f');
assert.equal(md.length,count);
assert.equal(tex.length,count);
let commands=0, numbers=0, replies=0, cells=0;
for (const [i,section] of md.entries()) {
    const id=String(1+(rust?i:Math.floor(i/2))).padStart(2,'0');
    const folder='Kelvin'+(rust?'':i%2?'W':'C')+id;
    const project=rust ? section.match(/^Set-Location (0\d-[a-z-]+\/rust)$/m)[1] :
        section.match(/\$project = '(?:\.\\)?([^']+)'/)[1];
    const relative=project+(rust?'':'/build')+'/lesson.ipynb';
    const [study,language]=project.split('/');
    assert.ok(study.startsWith(id+'-'));
    assert.equal(language,rust?'rust':i%2?'wolframscript':'c3');
    const book=pages.slice(stride*i,stride*i+size);
    assert.equal(book.length,size);
    for(const [j,page] of book.entries()){
        assert.ok(page.includes('PART '+(j+1)+' OF '+size) && page.includes(relative));
        assert.match(page.trimEnd(),new RegExp('\\s'+(start+stride*i+j)+'$'));
    }
    const runtime=['%USERPROFILE%',folder,study,language,'build','jupyter','runtime'].join('\\');
    const launchIndex=rust ? (sandbox?7:3) : sandbox?9:4;
    const launch=book[launchIndex], answersPage=book[launchIndex+1];
    if(rust) {
        assert.ok(launch.includes('cargo run --release --locked -- lab'));
        assert.ok(launch.includes('http://127.0.0.1:'));
    } else {
        assert.ok(section.includes(runtime) && launch.includes(runtime));
        assert.ok(launch.includes('jpserver-file-to-run-'));
    }
    for(const option of ['--detach','--locked','--release']) assert.ok(book[sandbox?6:2].includes(' '+option+' '));
    if(sandbox && !rust && i%2){
        const data=fs.readFileSync(path.join(project,'publication.zip'));
        const digest=createHash('sha256').update(data).digest('hex').toUpperCase();
        assert.ok(section.includes(digest) && book[8].includes(digest),'Archive mismatch '+project);
    }
    // Match whole printed lines in order. This detects broken paths, wrapped
    // commands, changed quotes and a missing second occurrence of a command.
    // Include the two video filenames on the desktop answer pages too.
    const ps=[...section.matchAll(/\x60{3}(?:powershell|text|xml)\n([\s\S]*?)\n\x60{3}/g)]
        .flatMap(b=>b[1].split('\n'));
    const register = String.raw`.\.venv\Scripts\python.exe support\windows\register_posim.py`;
    const list = String.raw`.\.venv\Scripts\python.exe -m jupyter kernelspec list`;
    const positions = ps.flatMap((line,k) => line===register ? [k] : []);
    assert.equal(positions.length,2,project);
    const [first,again] = positions;
    assert.equal(ps[first-2],'cargo build --release --locked -p posim',project);
    assert.equal(ps[first-1],'Set-Location ..',project);
    assert.equal(ps[first+1],list,project);
    assert.equal(ps[again+1],list,project);
    assert.ok(book[sandbox?6:2].includes(register) && book.at(-1).includes(register),project);
    assert.ok(launch.includes('Change Kernel...') && launch.includes('No Kernel'),project);
    const verbatim=[...tex[i].matchAll(/\\begin\{Verbatim\}\n([\s\S]*?)\n\\end\{Verbatim\}/g)]
        .flatMap(b=>b[1].split('\n'));
    assert.deepEqual(ps,verbatim,project);
    assert.deepEqual(ps.filter(line=>line.endsWith('.webm')),['videos/wave.webm','videos/profiles.webm'],project);
    const lines=book.join('\n').split('\n').map(line=>line.trim());
    let previous=-1;
    for(const command of ps){
        previous=lines.indexOf(command.trim(),previous+1);
        assert.ok(previous>=0,project+' missing printed command '+command);
        commands++;
    }
    // Compare every numeric reply, in cell order, to the six significant
    // digits on the answer page. Compare all replies with the reference text.
    const reference=JSON.parse(read(path.join(study,'rust','lesson.ipynb')));
    const file=path.join(home,folder,relative);
    const notebook=saved?JSON.parse(read(file)):reference;
    assert.equal(notebook.metadata.kernelspec.name,'posim');
    assert.equal(notebook.cells.length,reference.cells.length);
    const outputs=notebook.cells.filter(c=>c.cell_type==='code');
    const expected=reference.cells.filter(c=>c.cell_type==='code');
    const [,count,length]=answersPage.match(/Look for (\d+) replies across (\d+) code cells/);
    const answers=answersPage.split(rust?'14. Inspect':'16. Inspect')[0].split(/^Cell /m).slice(1);
    assert.equal(outputs.length,+length);
    assert.equal(answers.length,+length);
    let observed=0;
    for(const [j,cell] of outputs.entries()){
        const [,index,size]=answers[j].match(/^(\d+) *\/ *(\d+) repl/);
        assert.equal(j+1,+index);
        assert.equal(cell.outputs.length,+size);
        assert.equal(text(cell.source),text(expected[j].source));
        const plain=output=>text(output.data['text/plain']).trim();
        const actual=cell.outputs.map(plain);
        assert.deepEqual(actual,expected[j].outputs.map(plain));
        const printed=answers[j].split('\n').map(v=>v.trim()).find(v=>v&&/^[-.0-9Ee+ ]+$/.test(v));
        const values=actual.filter(v=>v && Number.isFinite(Number(v)));
        assert.deepEqual(values.map(v=>Number(Number(v).toPrecision(6))),printed.split(/\s+/).map(Number),project);
        numbers+=values.length;
        observed+=actual.length;
        cells++;
    }
    assert.equal(observed,+count);
    replies+=observed;
    console.log('PASS',project,ps.length,'lines,',observed,'replies');
}
assert.deepEqual([cells,replies,numbers],rust?[20,122,59]:[40,244,118]);
// Two command pairs per route, first after the build, then on return.
const priorLines = rust ? (sandbox ? 1044 : 294) : sandbox ? 2490 : 702;
assert.equal(commands,priorLines + 4 * count);
console.log({lines:commands,cells,replies,numbers,saved,sandbox,rust});
