'use strict';
const {test} = require('node:test');
const assert = require('node:assert/strict');
const {createServer} = require('node:http');
const {once} = require('node:events');
const {serverReady} = require('./readiness.cjs');

test('require a live Jupyter version reply before opening or reopening', async t => {
    const requests = [];
    let reply = '{}';
    const server = createServer((request, response) => {
        requests.push(request.url);
        response.setHeader('Connection','close');
        response.end(reply);
    });
    t.after(() => server.close());
    server.listen(0,'127.0.0.1');
    await once(server,'listening');
    const port = server.address().port;
    await new Promise(resolve => server.close(resolve));
    assert.equal(await serverReady(port), false);
    server.listen(port,'127.0.0.1');
    await once(server,'listening');
    assert.equal(await serverReady(port), false);
    reply = JSON.stringify({version:'2.17.0'});
    assert.equal(await serverReady(port), true);
    assert.deepEqual(requests, ['/api','/api']);
});
