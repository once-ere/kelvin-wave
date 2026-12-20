#!/usr/bin/env bash
# Run in a new clone after activating .venv and building posim with ports/engine.sh.
# This checks the installed software. Record the initial state separately, before setup.
set -euo pipefail
cd "$(dirname "$0")/.."
test "$(command -v python)" = "$PWD/.venv/bin/python"
test -x .upstream/target/release/posim
export RUSTUP_TOOLCHAIN=stable PYTHONDONTWRITEBYTECODE=1
unset CARGO_TARGET_DIR CARGO_BUILD_TARGET
out="$PWD/support/target/calculator-evidence"
mkdir -p support/target
# Never overwrite an earlier test, even if it was interrupted.
mkdir "$out"
{
  git rev-parse HEAD
  uname -sm
  if [[ "$(uname -s)" == Darwin ]]; then
    sw_vers
    xcode-select -p
    pkgutil --pkg-info com.apple.pkg.CLTools_Executables
    xcrun --find clang
    xcrun --find ld
  else
    cat /etc/os-release
    ld --version | sed -n '1p'
  fi
  cc --version | sed -n '1p'
  git --version
  rustc -vV
  cargo -V
  python -V
  python -m pip list | grep -E '^(jupyterlab |ipykernel |nbconvert |pyzmq )'
  git -C .upstream rev-parse HEAD
} | tee "$out/system.txt"

# Compare every archived file, including both PDFs, before Cargo adds build files.
scratch=$(mktemp -d)
python -m zipfile -e gemini/coastal_kelvin_wave.zip "$scratch"
package="$scratch/coastal_kelvin_wave"
diff -r -x target gemini/coastal_kelvin_wave "$package"
python - <<'PY' | tee "$out/archive.txt"
import hashlib
from pathlib import Path
from zipfile import ZipFile

archive = Path("gemini/coastal_kelvin_wave.zip")
print(hashlib.sha256(archive.read_bytes()).hexdigest(), archive)
with ZipFile(archive) as z:
    names = z.namelist()
    if len(names) != len(set(names)) or z.testzip() is not None:
        raise SystemExit("Duplicate or damaged archive entry")
    for name in names:
        data = (archive.parent / name).read_bytes()
        if data != z.read(name):
            raise SystemExit(f"Archive differs from {name}")
        print(hashlib.sha256(data).hexdigest(), name)
PY
python -m unittest discover -s gemini -v 2>&1 | tee "$out/python-tests.txt"
(
  cd gemini/coastal_kelvin_wave
  cargo fmt --check
  cargo clippy --release --locked --all-targets -- -D warnings
  cargo build --release --locked
  cargo test --release --locked 2>&1 | tee "$out/rust-tests.txt"
)
(
  cd "$package"
  cargo build --release --locked
  cargo test --release --locked 2>&1 | tee "$out/zip-tests.txt"
)
for example in notebook_01 gemini_default; do
  flags=(--csv)
  if [[ "$example" == notebook_01 ]]; then flags+=(--notebook-01); fi
  python gemini/kelvin_wave_calculator.py "${flags[@]}" > "$out/$example-python.csv"
  gemini/coastal_kelvin_wave/target/release/coastal_kelvin_wave "${flags[@]}" > "$out/$example-rust.csv"
  "$package/target/release/coastal_kelvin_wave" "${flags[@]}" | diff - "$out/$example-rust.csv"
done
(
  cd 01-shallow-water/rust
  cargo test --release --locked
  cargo run --release --locked -- check
  cargo run --release --locked -- execute
) 2>&1 | tee "$out/notebook.txt"
file .upstream/target/release/posim 01-shallow-water/rust/target/release/shallow-water \
  gemini/coastal_kelvin_wave/target/release/coastal_kelvin_wave \
  "$package/target/release/coastal_kelvin_wave" | tee -a "$out/system.txt"
python gemini/verify.py --output "$out/comparison.csv" | tee "$out/verification.txt"
if cmp -s gemini/verification/comparison.csv "$out/comparison.csv"; then
  echo "Comparison table identical to the published table."
else
  echo "Numerical checks passed. Inspect differences in the saved table."
fi
git diff --exit-code --stat
echo "Reports saved in $out"
