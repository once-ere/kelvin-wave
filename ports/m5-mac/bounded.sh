#!/bin/bash
# Each Actions job has one purpose, one input revision, and its own deadline.
# No publisher output or Jupyter configuration is reused from the host.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
stage=$1
test "$(git rev-parse HEAD)" = "$GITHUB_SHA"
test "$RUNNER_ENVIRONMENT" = github-hosted
test "$(uname -sm)" = 'Darwin arm64'
git status --short --branch
git remote get-url origin
log="record/$stage.txt"
pair=${stage##*-}
lessons=(01-shallow-water 02-baroclinic-ocean 03-rotating-channel
         04-equatorial-topology 05-warming-climate 06-fjords-lakes)
case "$pair" in
  12|34|56) studies=("${lessons[${pair:0:1}-1]}" "${lessons[${pair:1:1}-1]}") ;;
  engine|archive) ;;
  *) exit 2 ;;
esac

# tar preserves execute permission, which the artifact service strips.
save_bundle() {
    COPYFILE_DISABLE=1 tar -czf "record/$stage.tgz" "$@"
    (cd record && shasum -a 256 "$stage.tgz" > "$stage.sha256")
}
restore() {
    grep -Fx "Revision $GITHUB_SHA" "incoming/$1.txt"
    grep '^Completed ' "incoming/$1.txt"
    (cd incoming && shasum -a 256 -c "$1.sha256")
    tar -xzf "incoming/$1.tgz"
}
python_env() {
    python3.13 -m venv .venv
    . .venv/bin/activate
    python3 -m pip install -q --disable-pip-version-check pillow "$@"
    python3 -m pip check
    python3 -V >> "$log"
    python3 -m pip list --format=freeze > "record/$stage-packages.txt"
}

case "$stage" in
  engine)
    bash ports/engine.sh
    git -C .upstream rev-parse HEAD >> "$log"
    file .upstream/target/release/posim | tee -a "$log"
    shasum -a 256 .upstream/target/release/posim >> "$log"
    brew install python@3.13
    python_env
    if command -v wolframscript; then
        echo "Local Wolfram installation detected. License and approval must be checked separately." >> "$log"
    else
        echo "BLOCKED native Wolfram publishing. No wolframscript on this runner." >> "$log"
    fi
    # Exact Windows outputs from licensed 15.0.1, separately identified.
    python3 ports/verification/wolfram-d1077b4/transfer.py --recover . | tee -a "$log"
    save_bundle .upstream/target/release/posim .upstream/jupyter 0[1-6]-*/wolframscript/build
    ;;
  readers-*)
    rustc -vV | tee -a "$log"
    bins=()
    for s in "${studies[@]}"; do
        (
            cd "$s/rust"
            cargo build --locked --release
            cargo test --locked --release
        ) | tee -a "$log"
        bin="$s/rust/target/release/${s#*-}"
        file "$bin" | grep arm64 | tee -a "$log"
        shasum -a 256 "$bin" >> "$log"
        bins+=("$bin")
    done
    save_bundle "${bins[@]}"
    ;;
  publishers-*)
    restore engine
    brew install cmake python@3.13 ffmpeg-full
    export PATH="$(brew --prefix ffmpeg-full)/bin:$PATH"
    python_env jupyterlab nbconvert ipykernel
    export KELVIN_C3_HOME="$RUNNER_TEMP/c3"
    bash ports/m5-mac/compiler.sh "${studies[@]}" | tee -a "$log"
    files=()
    for s in "${studies[@]}"; do
        dir="$s/c3/build"
        "$dir/kelvin" build | tee -a "$log"
        "$dir/kelvin" media-wolfram | tee -a "$log"
        # Include only the registered products and executable, no session data.
        (cd "$dir" && shasum -a 256 -c verification/SHA256SUMS)
        files+=("$dir/kelvin" "$dir/verification/SHA256SUMS")
        while read -r digest name; do
            [[ "$name" =~ ^[a-zA-Z./]+$ && "$name" != *..* && "$name" != /* ]]
            files+=("$dir/$name")
        done < "$dir/verification/SHA256SUMS"
    done
    save_bundle "${files[@]}"
    ;;
  wolframscript-*|rust-*|c3-*)
    node --test ports/browser/readiness.test.cjs
    restore engine
    restore "readers-$pair"
    edition=${stage%-*}
    if [[ "$edition" == c3 ]]; then restore "publishers-$pair"; fi
    brew install python@3.13 ffmpeg
    python_env jupyterlab nbconvert ipykernel
    ffmpeg -version | sed -n '1p' >> "$log"
    npm ci --prefix ports/browser --ignore-scripts --no-audit --no-fund
    ports/browser/node_modules/.bin/playwright-core install chromium
    # Verify the transferred calculator before identifying it to the driver.
    grep '  .upstream/target/release/posim$' incoming/engine.txt | shasum -a 256 -c -
    export KELVIN_STAGED_ENGINE=$(grep -Ex '[a-f0-9]{40}' incoming/engine.txt)
    test "$KELVIN_STAGED_ENGINE" = f656982a9eed262f5d99a7dba1753f3f19171f87
    export KELVIN_REBUILT=1
    # Store each finished session separately. Do not collect live server files.
    mkdir -p record/"$stage"
    raw=support/target/native-browser
    for s in "${studies[@]}"; do
        caffeinate -di node ports/browser/windows-projects.cjs . --native "$edition" "$s"
        cp "$raw/$s-$edition.json" "$raw/$s-$edition-"*.png \
            "$raw/$s-$edition-saved.ipynb" "$raw/$s-$edition-practice.ipynb" "record/$stage/"
        cp "$raw/$edition-attempts.json" "record/$stage/$s-$edition-attempts.json"
    done
    ;;
  archive)
    restore engine
    for p in 12 34 56; do
        restore "readers-$p"
        restore "publishers-$p"
    done
    brew install python@3.13 ffmpeg
    python_env
    python3 ports/m5-mac/assemble.py
    ;;
  *) exit 2 ;;
esac
git diff --exit-code --stat
