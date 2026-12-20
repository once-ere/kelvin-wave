#!/bin/bash
# The first stage runs with Apple's /bin/bash 3.2 and stock macOS utilities.
# Download this file, do not pipe it into a shell. See AUTOMATIC.md.
set -euo pipefail
umask 077

fail() { printf '\nSTOP. %s\n' "$*" >&2; exit 1; }
stamp() { date -u '+%Y-%m-%dT%H:%M:%SZ'; }
fingerprint() { shasum -a 256 "$1" | awk '{print $1}'; }
exists() { [[ -e "$1" || -L "$1" ]]; }

# A physical M5 is deliberately rejected. This series of checks precedes
# every write, download, installer, password prompt and resume operation.
guest_only() {
    [[ "$(uname -sm)" == "Darwin arm64" ]] || fail "Use native Terminal in the Apple silicon macOS guest."
    model=$(/usr/sbin/sysctl -n hw.model)
    [[ "$model" == VirtualMac* ]] || fail "This is not an Apple virtual Mac. Leave the host unchanged."
    [[ "$(id -u)" != 0 ]] || fail "Start as the guest user, without sudo."
    login=$(id -un)
    [[ "$HOME" == "/Users/$login" && -d "$HOME" && ! -L "$HOME" ]] || fail "A local guest home directory is required."
    [[ " $(id -Gn) " == *" admin "* ]] || fail "Use a local administrator account inside the guest."
    if [[ "$action" == --rehearsal ]]; then
        [[ "$login" == runner && "${RUNNER_ENVIRONMENT:-}" == github-hosted &&
            "${GITHUB_ACTIONS:-}" == true && "${GITHUB_REPOSITORY:-}" == once-ere/kelvin-wave &&
            "${GITHUB_SHA:-}" =~ ^[0-9a-f]{40}$ ]] || fail "Reinstallation mode is for the disposable GitHub job only."
    else
        [[ -t 0 && -t 1 ]] || fail "Run the saved file from a Terminal window in the guest."
    fi
}

# Apple's /usr/bin/git, clang and python3 may be launchers on a new disk.
# Do not invoke them before the user has requested installation.
inspect_start() {
    local tool item
    printf 'Time %s\nModel %s\n' "$(stamp)" "$model"
    uname -sm
    sw_vers
    if xcode-select -p >/dev/null 2>&1; then fail "An Apple developer directory is selected."; fi
    if [[ "$action" != --rehearsal ]]; then
        if /usr/sbin/pkgutil --pkg-info com.apple.pkg.CLTools_Executables >/dev/null 2>&1; then
            fail "The Command Line Tools already have an installation receipt."
        fi
        for item in /Applications/Wolfram*.app /Applications/Mathematica*.app "$HOME"/Applications/Wolfram*.app \
            /usr/local/Homebrew "$HOME"/Applications/Xcode*.app "$HOME/.jupyter" \
            "$HOME/Library/Jupyter" "$HOME/Library/Caches/pip" "$HOME/Library/Caches/Homebrew" \
            "$HOME/.cache/pip" "$HOME/.npm" "$HOME/.venv" "$HOME/Library/Caches/ms-playwright" \
            /Library/Frameworks/Python.framework "$HOME/Library/Python"; do
            if exists "$item"; then fail "Prior development or notebook setup found at $item"; fi
        done
        for tool in git clang clang++ gcc cc make ld python3; do
            item=$(command -v "$tool" || true)
            [[ -z "$item" || "$item" == "/usr/bin/$tool" ]] || fail "A non-system $tool is available."
        done
        echo "No Apple command line tools receipt or additional development environment found."
    else
        echo "REINSTALLATION ONLY. GitHub supplied a developer image before this test."
    fi
    for item in /Applications/Xcode*.app /Library/Developer/CommandLineTools /opt/homebrew \
        "$HOME/.rustup" "$HOME/.cargo" "$project" "$records"; do
        if exists "$item"; then fail "Already present at $item. Never remove tools to simulate a new guest."; fi
    done
    for tool in cmake c3c wolframscript brew rustup cargo rustc python3.13 jupyter jupyter-lab ffmpeg ffprobe posim node npm; do
        if command -v "$tool" >/dev/null 2>&1; then fail "Unexpected preinstalled tool $tool"; fi
        echo "ABSENT $tool"
    done
    echo "No selected developer directory, project or prior test results."
}

# Save installer bytes and verify them before executing. Never accept a new
# checksum automatically when a download changes.
download() {
    local url=$1 output=$2 expected=$3
    /usr/bin/curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 "$url" -o "$output"
    [[ "$(fingerprint "$output")" == "$expected" ]] || fail "Checksum mismatch for $url"
    printf '%s  %s\n' "$expected" "$url" >> "$attempt/installers.txt"
}

# Prompts for Apple's installer and Homebrew must remain on the terminal.
# Only the subsequent noninteractive build and browser stages use a log.
install_tools() {
    if [[ "$action" != --rehearsal ]] && ! xcode-select -p >/dev/null 2>&1; then
        echo "Choose Install in the guest. Read the terms and wait for Done."
        xcode-select --install || fail "Check Software Update in the guest, then resume."
        read -r -p "When installation has finished, press Return here. " answer
        xcode-select -p >/dev/null 2>&1 || fail "Apple tools are not ready. Finish the installation and resume."
    fi
    if [[ ! -x /opt/homebrew/bin/brew ]]; then
        download "https://raw.githubusercontent.com/Homebrew/install/6e00322e1cb8d4a9f048a35857771ab8a3f4eb00/install.sh" \
            "$attempt/homebrew.sh" 1a3e980f037257256f665a6dd3a67091d6f760e62459ea73c1bbd2e454c6530b
        if [[ "$action" == --rehearsal ]]; then
            # The Homebrew installer obtains the Apple tools via Software Update.
            NONINTERACTIVE=1 /bin/bash "$attempt/homebrew.sh"
        else
            /bin/bash "$attempt/homebrew.sh"
        fi
    fi
    [[ "$(xcode-select -p)" == /Library/Developer/CommandLineTools ]] || fail "Unexpected Apple developer directory."
    /usr/sbin/pkgutil --pkg-info com.apple.pkg.CLTools_Executables
    xcrun --find clang
    xcrun --find ld
    git --version
    eval "$(/opt/homebrew/bin/brew shellenv)"
    if [[ "$mode" == published ]]; then
        brew install python@3.13 ffmpeg
    else
        brew install python@3.13 cmake ffmpeg-full
        export PATH="$(brew --prefix ffmpeg-full)/bin:$PATH"
    fi
    python3.13 --version
    ffmpeg -version | sed -n '1p'
    if [[ ! -x "$HOME/.cargo/bin/rustup" ]]; then
        download "https://static.rust-lang.org/rustup/archive/1.29.4/aarch64-apple-darwin/rustup-init" \
            "$attempt/rustup-init" 217d1f3386b158fa54c14e234bf59b060abfb955d511e2603e94ace0467796f8
        chmod 700 "$attempt/rustup-init"
        "$attempt/rustup-init" -y --profile minimal --no-modify-path --default-toolchain stable
    fi
    export PATH="$HOME/.cargo/bin:$PATH" RUSTUP_TOOLCHAIN=stable
    rustup toolchain install stable --profile minimal
    rustc -vV | grep -Fx "host: aarch64-apple-darwin"
}

# Activation belongs to the operator. Keep sign-in, prompts and credentials
# out of course.log and the archive. Never use a remote kernel.
wolfram_ready() {
    local answer
    echo 'Inside this guest install and activate Wolfram with wolframscript.'
    echo 'See https://support.wolfram.com/46070 and AUTOMATIC.md step 3.'
    echo 'Do not type credentials here. Type READY after activation, or stop and use --resume.'
    read -r answer
    [[ "$answer" == READY ]] || fail "No activation confirmed. Resume when ready."
    export PATH="$PATH:/usr/local/bin"
    command -v wolframscript >/dev/null || fail "Install wolframscript.pkg inside the guest."
    wolframscript -local -code 'If[$SystemID =!= "MacOSX-ARM64", Exit[1]]; Print[$SystemID]; Print[StringJoin["Wolfram ",First[StringSplit[$Version]]]]; Exit[0]' \
        > "$attempt/kernel.txt" || fail "The local Apple silicon Wolfram kernel failed."
    grep -Fx 'MacOSX-ARM64' "$attempt/kernel.txt" || fail "No native Wolfram kernel."
}

publishers() {
    local lesson folder name
    export KELVIN_C3_HOME="$attempt/c3"
    # Keep every interrupted build. Neither language may inherit an old
    # notebook, image, video, executable, CMake cache or file register.
    for lesson in 0[1-6]-*; do
        for name in c3 wolframscript; do
            folder="$lesson/$name/build"
            if exists "$folder"; then
                [[ "$action" == --resume && -d "$folder" && ! -L "$folder" ]] ||
                    fail "Unexpected publisher folder $folder"
                mv "$folder" "$attempt/previous-$lesson-$name"
            fi
        done
    done
    /bin/bash ports/m5-mac/compiler.sh
    cmake --version | sed -n '1p' >> "$attempt/versions.txt"
    "$KELVIN_C3_HOME/c3c" --version | sed -n '1p' >> "$attempt/versions.txt"
    if [[ "$mode" == rehearsal ]]; then
        echo "Rehearsal only. Loading 6 exact WolframScript rebuilds from licensed Windows."
        python3 ports/verification/wolfram-d1077b4/transfer.py --recover .
    else
        grep -Fx 'MacOSX-ARM64' "$attempt/kernel.txt"
        grep -E '^Wolfram [0-9.]+$' "$attempt/kernel.txt" >> "$attempt/versions.txt" ||
            fail "Check the local Wolfram version."
    fi
    for lesson in 0[1-6]-*; do
        echo "$(stamp) $lesson C3 build" >> "$attempt/builds.txt"
        "$lesson/c3/build/kelvin" build
        if [[ "$mode" == source ]]; then
            echo "$(stamp) $lesson WolframScript local build" >> "$attempt/builds.txt"
            wolframscript -local -script "$PWD/$lesson/wolframscript/main.wls" build
        else
            echo "$(stamp) $lesson WolframScript Windows transfer" >> "$attempt/builds.txt"
        fi
        # Check the Wolfram renderings against the independent C3 equations.
        "$lesson/c3/build/kelvin" media-wolfram
        echo "$(stamp) $lesson both completed" >> "$attempt/builds.txt"
    done
    python3 ports/m5-mac/publications.py "$attempt"
    export KELVIN_REBUILT=1
}

run_course() {
    local source=https://github.com/once-ere/kelvin-wave.git
    if ! exists "$project"; then
        git clone --branch main "$source" "$project"
    fi
    [[ ! -L "$project" && -d "$project/.git" ]] || fail "Use the clone created by this installation."
    cd "$project"
    [[ "$(git remote get-url origin)" == "$source" ]] || fail "Unexpected project source."
    git diff --quiet HEAD -- || fail "The guest clone contains edits. Keep your work."
    cmp -s "$script" ports/m5-mac/install.sh || fail "The downloaded script differs from this clone. Check the revision."
    revision=$(git rev-parse HEAD)
    if [[ "$action" == --rehearsal ]]; then
        [[ "$revision" == "$GITHUB_SHA" ]] || fail "main changed before cloning."
    fi
    if [[ -f "$records/revision" ]]; then
        [[ "$(cat "$records/revision")" == "$revision" ]] || fail "The revision changed since the first attempt."
    else
        echo "$revision" > "$records/revision"
    fi
    if [[ ! -x .venv/bin/python3 ]]; then python3.13 -m venv .venv; fi
    . .venv/bin/activate
    [[ "$(command -v python3)" == "$project/.venv/bin/python3" ]] || fail "Wrong Python environment."
    python3 -m pip install jupyterlab ipykernel nbconvert pillow
    python3 -m pip check
    python3 -m pip list --format=freeze > "$attempt/python-packages.txt"
    brew list --versions > "$attempt/brew-packages.txt"
    {
        sw_vers
        /usr/sbin/pkgutil --pkg-info com.apple.pkg.CLTools_Executables
        clang --version | sed -n '1p'
        git --version
        brew --version
        cargo --version
        rustc -vV
        python3 --version
        ffmpeg -version | sed -n '1p'
    } > "$attempt/versions.txt"
    /bin/bash ports/engine.sh
    for edition in rust c3 wolframscript; do
        /bin/bash ports/verify.sh "$edition"
    done
    unset KELVIN_REBUILT
    if [[ "$mode" != published ]]; then publishers; fi
    # Preserve incomplete browser evidence. Never mix two runs.
    raw="$project/support/target/native-browser"
    if exists "$raw"; then
        [[ -d "$raw" && ! -L "$raw" ]] || fail "Unexpected browser output path."
        mv "$raw" "$attempt/previous-browser"
    fi
    /bin/bash ports/clean-install/inspect.sh
    git diff --exit-code --stat
    python3 ports/m5-mac/report.py "$attempt"
}

main() {
    [[ $# == 1 ]] || fail "Use --check, --install, --published or --resume."
    action=$1
    case "$action" in --check|--install|--published|--resume|--rehearsal) ;; *) fail "Unknown option." ;; esac
    guest_only
    project="$HOME/kelvin-wave"
    records="$HOME/Kelvin-Verification"
    script=$(cd "$(dirname "$0")" && pwd -P)/$(basename "$0")
    [[ -f "$script" ]] || fail "Download the script first."
    case "$action" in
        --published) mode=published ;;
        --rehearsal) mode=rehearsal ;;
        *) mode=source ;;
    esac
    if [[ "$action" == --resume ]]; then
        [[ -d "$records" && ! -L "$records" && -O "$records" && -f "$records/initial.txt" &&
            -f "$records/installer.sha256" && ! -e "$records/completed" ]] || fail "No unfinished guest installation."
        [[ "$(cat "$records/installer.sha256")" == "$(fingerprint "$script")" ]] || fail "Use the original installer."
        grep -qx 'History confirmed by guest user' "$records/initial.txt" || fail "Cannot resume a rehearsal as a first installation."
        mode=$(cat "$records/mode")
        [[ "$mode" == source || "$mode" == published ]] || fail "Invalid installation mode."
    else
        initial=$(inspect_start)
        printf '%s\n' "$initial"
        if [[ "$action" == --check ]]; then echo "Inspection only. No installation requested."; return; fi
        if [[ "$action" != --rehearsal ]]; then
            if [[ "$mode" == source ]]; then
                echo "Source build. You need a local Wolfram license usable in the guest."
            else
                echo "Published editions only. No C3 or WolframScript builds."
            fi
            echo "Continue only in a new guest with no migration, shared folders, Xcode or earlier developer setup."
            read -r -p "Type NEW to confirm this history and install the tools in this guest. " answer
            [[ "$answer" == NEW ]] || fail "Installation cancelled."
            history="History confirmed by guest user"
        else
            history="GitHub reinstallation"
        fi
        mkdir "$records"
        echo "$mode" > "$records/mode"
        printf '%s\n%s\n' "$initial" "$history" > "$records/initial.txt"
        fingerprint "$script" > "$records/installer.sha256"
        /usr/sbin/pkgutil --pkgs > "$records/initial-receipts.txt"
    fi
    export PATH=/usr/bin:/bin:/usr/sbin:/sbin
    unset CARGO_HOME RUSTUP_HOME CARGO_TARGET_DIR CARGO_BUILD_TARGET PYTHONPATH PYTHONHOME VIRTUAL_ENV
    attempt=$(mktemp -d "$records/attempt.XXXXXXXX")
    echo "Private results in $attempt"
    echo "$(stamp) $action" > "$attempt/start.txt"
    trap 'code=$?; if [[ $code != 0 ]]; then echo "Test incomplete. Keep $attempt and the original installer. See AUTOMATIC.md." >&2; fi' EXIT
    install_tools
    if [[ "$mode" == source ]]; then wolfram_ready; fi
    # Keep errexit active throughout the build, even in Bash 3.2.
    run_course > >(tee "$attempt/course.log") 2>&1
    [[ -s "$attempt/RESULTS.md" && -s "$attempt/evidence.zip" ]] || fail "Missing final evidence."
    basename "$attempt" > "$records/completed"
    echo "PASS. All 18 notebooks verified. Open $attempt/RESULTS.md"
}

main "$@"
