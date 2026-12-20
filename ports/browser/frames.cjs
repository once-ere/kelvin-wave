'use strict';
const assert = require('node:assert/strict');
const {execFileSync} = require('node:child_process');

// Decode a complete image or movie for either browser suite. FFmpeg
// computes a separate digest for each uncompressed RGB picture. Each
// output row contains stream, decoding time, display time, duration,
// byte count and digest. Reject a missing, extra or truncated picture.
function decode(file, count) {
    const report = execFileSync('ffmpeg', ['-nostdin', '-v', 'error', '-xerror',
        '-threads', '1', '-filter_threads', '1', '-i', file, '-map', '0:v:0',
        '-pix_fmt', 'rgb24', '-fps_mode', 'passthrough', '-threads', '1',
        '-f', 'framehash', '-hash', 'sha256', '-'], {encoding:'utf8', windowsHide:true});
    assert.match(report, /^#dimensions 0: 1000x560\r?$/m, file);
    const rows = report.trim().split(/\r?\n/).filter(line => !line.startsWith('#'));
    assert.equal(rows.length, count, file);
    return rows.map((row, index) => {
        const columns = row.split(',').map(s => s.trim());
        assert.equal(columns.length, 6, file);
        assert.deepEqual(columns.slice(0, 5).map(Number), [0, index, index, 1, 1000*560*3], file);
        assert.match(columns[5], /^[0-9a-f]{64}$/, file);
        return columns[5];
    });
}

module.exports = {decode};
