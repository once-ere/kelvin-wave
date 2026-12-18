#!/usr/bin/env bash
# Start from this repository's root even if the caller was in another folder.
set -euo pipefail
cd "$(dirname "$0")/.."
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64)
    name=rustSolveIt_macos-silicon_SUNDIALS_7_8_0
    commit=f656982a9eed262f5d99a7dba1753f3f19171f87
    host=aarch64-apple-darwin
    ;;
  Linux-x86_64)
    name=rustSolveIt_linux_SUNDIALS_7_8_0
    commit=c5eb83d9e27a7b3c7fc98823a87686e001121b2c
    host=x86_64-unknown-linux-gnu
    ;;
  *) echo "Use a native Apple silicon terminal or x86-64 Linux." >&2; exit 1 ;;
esac
rustc -vV | grep -Fx "host: $host" || {
  echo "Choose Rust for $host in this terminal." >&2
  exit 1
}
url="https://github.com/once-ere/$name.git"
# Keep local work safe. An existing engine must already be the right one.
if [[ ! -e .upstream ]]; then
  git clone --filter=blob:none --no-checkout "$url" .upstream
  git -C .upstream sparse-checkout set posim quantum physical_object special_functions sundials_rs vendor jupyter
  git -C .upstream checkout --detach "$commit"
fi
cd .upstream
if [[ "$(git remote get-url origin)" != "$url" || "$(git rev-parse HEAD)" != "$commit" ]] ||
   ! git diff --quiet HEAD --; then
  echo "Different or edited engine. Use a fresh kelvin-wave clone to preserve it." >&2
  exit 1
fi
echo "$url at $commit"
# Each Cargo project uses its own target folder.
unset CARGO_TARGET_DIR CARGO_BUILD_TARGET
cargo build --locked --release -p posim
test -x target/release/posim
test -f jupyter/kernelspec/kernel.json
echo "Engine ready in .upstream/target/release/posim"
