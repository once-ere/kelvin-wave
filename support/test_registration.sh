#!/usr/bin/env bash
# Run in a disposable checkout on the indicated GitHub-hosted machine.
set -euo pipefail
test "$RUNNER_ENVIRONMENT" = github-hosted
test ! -e .venv && test ! -e .upstream
test "$(git rev-parse HEAD)" = "$GITHUB_SHA"
unset JUPYTER_PATH PYTHONPATH POSIM_BIN
uname -sm
git rev-parse HEAD
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
case "$(uname -sm)" in
  "Darwin arm64")
    sw_vers
    xcode-select -p
    xcrun --find clang
    xcrun --find ld
    if ! command -v python3.13; then brew install python@3.13; fi
    python3.13 -m venv .venv
    ;;
  "Linux x86_64")
    cat /etc/os-release
    sudo apt-get update -qq
    sudo apt-get install -y python3-venv python3-pip
    /usr/bin/python3 -m venv .venv
    ;;
  *) exit 1 ;;
esac
. .venv/bin/activate
python3 -c "import sys; print(sys.executable)"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -m jupyterlab --version
bash ports/engine.sh
test ! -e .venv/share/jupyter/kernels/posim/kernel.json
.venv/bin/python3 support/register_posim.py
.venv/bin/python3 -m jupyter kernelspec list
deactivate
# Recreate the second invocation with the interpreter in this checkout.
.venv/bin/python3 support/register_posim.py
.venv/bin/python3 -m jupyter kernelspec list
.venv/bin/python3 - <<'PY'
import sys
from pathlib import Path
import nbformat
from nbclient import NotebookClient
from jupyter_client.kernelspec import KernelSpecManager

print(sys.version)
manager = KernelSpecManager()
assert {'python3', 'posim'} <= set(manager.find_kernel_specs())
assert Path(manager.get_kernel_spec('posim').resource_dir) == Path.cwd()/'.venv/share/jupyter/kernels/posim'
totals = [0, 0, 0]
for path in sorted(Path('.').glob('0[1-6]-*/*/lesson.ipynb')):
    doc = nbformat.read(path, as_version=4)
    assert doc.metadata.kernelspec.name == 'posim'
    cells = [c for c in doc.cells if c.cell_type == 'code']
    def replies():
        return [[out.data['text/plain'].strip() for out in c.outputs] for c in cells]
    want = replies()
    for cell in cells:
        cell.outputs = []
        cell.execution_count = None
    result = NotebookClient(doc, timeout=20, startup_timeout=20).execute()
    assert result.metadata.kernelspec.name == 'posim'
    assert all(c.execution_count for c in cells) and replies() == want
    count = sum(map(len, want))
    print('PASS', path, len(cells), count, flush=True)
    totals = [a+b for a,b in zip(totals, [1,len(cells),count])]
assert totals == [18, 60, 366]
print('PASS notebooks, cells, replies', *totals)
PY
