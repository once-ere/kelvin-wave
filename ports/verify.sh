#!/usr/bin/env bash
# Verify existing files. Publishing new pictures requires a separate command.
set -euo pipefail
cd "$(dirname "$0")/.."
unset CARGO_TARGET_DIR CARGO_BUILD_TARGET
edition=${1:-rust}
case "$edition" in
  rust|c3|wolframscript) ;;
  *) echo 'Choose rust, c3 or wolframscript.' >&2; exit 1 ;;
esac
test -x .upstream/target/release/posim || {
  echo "Run bash ports/engine.sh first." >&2
  exit 1
}
python3 -m pip check
cargo test --release --locked --manifest-path support/Cargo.toml
lessons=(01-shallow-water 02-baroclinic-ocean 03-rotating-channel
         04-equatorial-topology 05-warming-climate 06-fjords-lakes)
for lesson in "${lessons[@]}"; do
  (
    cd "$lesson/rust"
    echo "Checking $lesson/$edition"
    cargo build --release --locked
    cargo test --release --locked
    # The executable contains this subject's equations. Read the selected
    # edition's own register, notebook, script, figures and movies.
    bin="$PWD/target/release/${lesson#*-}"
    cd "../$edition"
    for action in check execute media; do
      "$bin" "$action"
    done
  )
done
echo "PASS  All six $edition lessons passed the saved, fresh execution and media checks."
