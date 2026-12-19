#!/usr/bin/env bash
# Steps 3 to 5 of ports/README.md. The operating system specific step must
# already have installed Git, a linker, FFmpeg and the indicated Python.
set -euo pipefail
cd "$HOME"
test ! -e .cargo && test ! -e .rustup && test ! -e kelvin-wave || exit 1
# -y accepts the rustup installer's default settings in a terminal without input.
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
. "$HOME/.cargo/env"
rustup toolchain install stable --profile minimal
export RUSTUP_TOOLCHAIN=stable
rustc -vV
cargo --version
git clone https://github.com/once-ere/kelvin-wave.git
cd kelvin-wave
pwd
# The workflow and lesson sources must be from the same main revision.
git rev-parse HEAD
test "$(git rev-parse HEAD)" = "$1"
case "$(uname -sm)" in
  'Darwin arm64') python3.13 -m venv .venv ;;
  'Linux x86_64') python3 -m venv .venv ;;
  *) exit 1 ;;
esac
. .venv/bin/activate
command -v python3
test "$(command -v python3)" = "$PWD/.venv/bin/python3"
python3 -m pip install jupyterlab ipykernel nbconvert
python3 -m pip check
python3 -V
python3 -m pip list | grep -E '^(jupyterlab |ipykernel |nbconvert |pyzmq )'
ffmpeg -version | sed -n '1p'
bash ports/engine.sh
bash ports/verify.sh
git diff --exit-code --stat
