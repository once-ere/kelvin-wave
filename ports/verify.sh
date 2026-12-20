#!/usr/bin/env bash
# Verify existing files. Publishing new pictures requires a separate command.
set -euo pipefail
cd "$(dirname "$0")/.."
unset CARGO_TARGET_DIR CARGO_BUILD_TARGET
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
    echo "Checking $lesson"
    cargo build --release --locked
    cargo test --release --locked
    for action in check execute media; do
      cargo run --release --locked -- "$action"
    done
  )
done
echo "PASS  All six lessons passed the saved, fresh execution and media checks."
