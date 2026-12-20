'use strict';

// A runtime file can appear before Jupyter listens on its socket. Probe the
// public version endpoint without the launch token. Do not follow redirects.
async function serverReady(port) {
    try {
        const response = await fetch('http://127.0.0.1:' + port + '/api', {
            redirect:'error', signal:AbortSignal.timeout(1000)
        });
        if (!response.ok) {
            await response.body?.cancel();
            return false;
        }
        const data = await response.json();
        return typeof data?.version === 'string' && data.version.length > 0;
    } catch {
        // A refused connection or a partial startup reply is not readiness.
        // The caller owns the deadline and checks for premature launcher exit.
        return false;
    }
}

module.exports = {serverReady};
