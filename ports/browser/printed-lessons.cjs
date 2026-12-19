// From the repository root, run node ports/browser/printed-lessons.cjs
// to check the published examples. Add --saved to read all twelve local
// notebooks after following the PDF. No command taken from the book is run.
'use strict';
const assert = require('node:assert/strict');
const {execFileSync} = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const home = require('node:os').homedir();
const read = file => fs.readFileSync(file,'utf8').replaceAll('\r','');
const text = value => Array.isArray(value) ? value.join('') : value;
const saved = process.argv.includes('--saved');
const md = read('instructions.md').split(/^## (?=0\d .* with (?:C3|WolframScript)$)/gm).slice(1);
const tex = read('instructions.tex').split(/^\\route(?=\{\d\d\}\{[^}]+\}\{Windows 11 \/ (?:C3|WolframScript)\})/gm).slice(1);
const pages = execFileSync('pdftotext',['-layout','-f','176','-l','260','instructions.pdf','-'],
    {encoding:'utf8',windowsHide:true,maxBuffer:4*1024*1024}).replaceAll('\r','').split('\f');
assert.equal(md.length,12);
assert.equal(tex.length,12);
let commands=0, numbers=0, replies=0, cells=0;
for (const [i,section] of md.entries()) {
    const id=String(1+Math.floor(i/2)).padStart(2,'0');
    const folder='Kelvin'+(i%2?'W':'C')+id;
    const project=section.match(/\$project = '\.\\([^']+)'/)[1];
    const study=project.slice(project.indexOf('-')+1);
    assert.ok(project.startsWith((i%2?'wolfram-':'c3-')+id+'-'));
    const book=pages.slice(1+7*i,8+7*i);
    assert.equal(book.length,7);
    for(const [j,page] of book.entries()){
        assert.ok(page.includes('PART '+(j+1)+' OF 7') && page.includes(project+'/build/lesson.ipynb'));
        assert.match(page.trimEnd(),new RegExp('\\s'+(177+7*i+j)+'$'));
    }
    const runtime=['%USERPROFILE%',folder,project,'build','jupyter','runtime'].join('\\');
    assert.ok(section.includes(runtime) && book[4].includes(runtime));
    assert.ok(book[4].includes('jpserver-file-to-run-'));
    for(const option of ['--detach','--locked','--release']) assert.ok(book[2].includes(' '+option+' '));
    // Match whole printed lines in order. This detects broken paths, wrapped
    // commands, changed quotes and a missing second occurrence of a command.
    const ps=[...section.matchAll(/\x60{3}powershell\n([\s\S]*?)\n\x60{3}/g)].flatMap(b=>b[1].split('\n'));
    const verbatim=[...tex[i].matchAll(/\\begin\{Verbatim\}\n([\s\S]*?)\n\\end\{Verbatim\}/g)]
        .flatMap(b=>b[1].split('\n')).filter(line=>!line.endsWith('.webm'));
    assert.deepEqual(ps,verbatim,project);
    const lines=book.join('\n').split('\n').map(line=>line.trim());
    let previous=-1;
    for(const command of ps){
        previous=lines.indexOf(command,previous+1);
        assert.ok(previous>=0,project+' missing printed command '+command);
        commands++;
    }
    // Compare every numeric reply, in cell order, to the six significant
    // digits shown on page six. Compare all replies with the reference text.
    const reference=JSON.parse(read(path.join(study,'lesson.ipynb')));
    const file=path.join(home,folder,project,'build','lesson.ipynb');
    const notebook=saved?JSON.parse(read(file)):reference;
    assert.equal(notebook.metadata.kernelspec.name,'posim');
    assert.equal(notebook.cells.length,reference.cells.length);
    const outputs=notebook.cells.filter(c=>c.cell_type==='code');
    const expected=reference.cells.filter(c=>c.cell_type==='code');
    const [,count,length]=book[5].match(/Look for (\d+) replies across (\d+) code cells/);
    const answers=book[5].split('16. Inspect')[0].split(/^Cell /m).slice(1);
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
assert.deepEqual([commands,cells,replies,numbers],[678,40,244,118]);
console.log({commands,cells,replies,numbers,saved});
