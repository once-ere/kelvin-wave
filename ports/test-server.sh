#!/usr/bin/env bash
# Exercise the real Lab server in a clean temporary checkout on a test runner.
# Console logs may contain a temporary login URL. Keep them under target.
set -euo pipefail
test "${GITHUB_ACTIONS:-}" = true || { echo "This script is for the test runner."; exit 1; }
cd "$(dirname "$0")/.."
for lesson in 0[1-6]-*; do
  (
    cd "$lesson/rust"
    export JUPYTER_CONFIG_DIR="$PWD/target/server-test"
    mkdir -p "$JUPYTER_CONFIG_DIR"
    echo 'c.ServerApp.open_browser = False' > "$JUPYTER_CONFIG_DIR/jupyter_server_config.py"
    bin="target/release/${lesson#*-}"
    "$bin" lab >target/lab.log 2>&1 &
    launcher=$!
    for ((i=0;i<60;i++)); do
      records=(target/jupyter/runtime/jpserver-*.json)
      [[ -s "${records[0]}" ]] && break
      kill -0 "$launcher"
      sleep 1
    done
    server="${records[0]}"
    port=$(jq -er '.port' "$server")
    token=$(jq -er '.token | select(length > 0)' "$server")
    # Use loopback only. Do not print the credential or follow redirects.
    request() {
      curl --silent --show-error --fail --max-time 15 --noproxy '*' \
        -H "Authorization: token $token" "http://127.0.0.1:$port/$1" "${@:2}"
    }
    request 'api/kernelspecs' | jq -e '.kernelspecs.posim.spec.argv[2] == "posim_kernel"' >/dev/null
    request 'api/contents/lesson.ipynb' | jq -e '.content.metadata.kernelspec.name == "posim"' >/dev/null
    request 'lab/tree/lesson.ipynb' >target/lab.html
    grep -qi 'jupyterlab' target/lab.html
    request api/shutdown -X POST >/dev/null
    wait "$launcher"
    test ! -e "$server"
    echo "PASS  JupyterLab served $lesson with posim and shut down"
  )
done
