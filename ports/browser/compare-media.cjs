// Compare a local Windows rebuild with the files in this checkout.
// node ports/browser/compare-media.cjs RUST_CHECKOUT C3_AND_WOLFRAM_CHECKOUT OUTPUT
// All inputs are read-only. OUTPUT must be a new directory. Check the
// results against the files actually served to the browser via media.csv.
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const {createHash} = require('node:crypto');
const {decode} = require('./frames.cjs');

const base = path.resolve(__dirname, '../..');
const args = process.argv.slice(2);
assert.equal(args.length, 3, 'Supply both checkouts and a new output directory');
const [rust, ports, output] = args.map(arg => path.resolve(arg));
const sha = bytes => createHash('sha256').update(bytes).digest('hex');
const subjects = fs.readdirSync(base).filter(name => /^0[1-6]-[a-z-]+$/.test(name)).sort();
assert.equal(subjects.length, 6);
const files = ['figures/geometry.png', 'figures/balance.png', 'graphs/comparison.png',
    'figures/field.png', 'videos/wave.webm', 'graphs/profiles.png', 'videos/profiles.webm'];
const inventory = ['project,file,local_sha256,published_sha256,same_bytes,only_track_identifiers_changed,pictures'];
const pictures = ['project,file,picture,local_rgb24_sha256,published_rgb24_sha256'];

// Test this particular publisher's WebM output. TrackUID and TagTrackUID
// refer to the same track. RFC 9559 sections 5.1.4.1.2 and 5.1.8.1.1.3
// specify the two element IDs. 0x88 denotes an eight-byte value. Compare
// *every* other byte. Never modify either file or assume fixed offsets.
function trackIdentifiersOnly(a, b) {
    if (a.length !== b.length) return false;
    let from = 0;
    for (const id of [0x73, 0x63]) {
        const marker = Buffer.from([id, 0xc5, 0x88]);
        const offset = a.indexOf(marker);
        if (offset < from || offset !== b.indexOf(marker)) return false;
        const start = offset + marker.length;
        if (start + 8 > a.length || !a.subarray(from, start).equals(b.subarray(from, start))) return false;
        if (from && (!a.subarray(from - 8, from).equals(a.subarray(start, start + 8)) ||
                     !b.subarray(from - 8, from).equals(b.subarray(start, start + 8)))) return false;
        from = start + 8;
    }
    return a.subarray(from).equals(b.subarray(from));
}

for (const subject of subjects) {
    for (const language of ['rust', 'c3', 'wolframscript']) {
        const project = subject + '/' + language;
        const work = language === 'rust' ? path.join(rust, project) : path.join(ports, project, 'build');
        for (const file of files) {
            const actual = path.join(work, file);
            const reference = path.join(base, project, file);
            assert.notEqual(fs.realpathSync(actual), fs.realpathSync(reference));
            const a = fs.readFileSync(actual), b = fs.readFileSync(reference);
            const equal = a.equals(b);
            const video = file.endsWith('.webm');
            const identifiers = video && !equal && trackIdentifiersOnly(a, b);
            const count = video ? 96 : 1;
            const local = decode(actual, count), published = decode(reference, count);
            assert.deepEqual(local, published, 'Decoded picture mismatch in ' + actual);
            inventory.push([project, file, sha(a), sha(b), equal, identifiers, count].join(','));
            local.forEach((digest, i) => pictures.push([project, file, i+1, digest, published[i]].join(',')));
        }
        console.log('PASS', project, '5 stills and 192 video frames');
    }
}
assert.equal(inventory.length, 127);
assert.equal(pictures.length, 3547);
fs.mkdirSync(output);
fs.writeFileSync(path.join(output, 'files.csv'), inventory.join('\n') + '\n');
fs.writeFileSync(path.join(output, 'decoded.csv'), pictures.join('\n') + '\n');
