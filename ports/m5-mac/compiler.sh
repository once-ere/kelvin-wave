#!/bin/bash
# Run from the repository root after installing CMake and FFmpeg.
# The installer sets this directory to a fresh, private attempt folder.
set -euo pipefail
: "${KELVIN_C3_HOME:?Set KELVIN_C3_HOME to the new c3 folder}"
[[ "${KELVIN_C3_HOME}" == /* ]]
test ! -e "$KELVIN_C3_HOME"
test ! -L "$KELVIN_C3_HOME"
parent=$(dirname "$KELVIN_C3_HOME")
test -d "$parent"
test "$KELVIN_C3_HOME" == "$parent/c3"
if [[ "$(uname -sm)" == 'Linux x86_64' ]]; then
    native=x86-64
    package="$parent/c3-linux.tar.gz"
    curl --proto '=https' --proto-redir '=https' -fsSL --retry 2 \
        https://github.com/c3lang/c3c/releases/download/v0.8.7/c3-linux.tar.gz -o "$package"
    echo "97b06a58b980da272911ced271660174b61a712644fdf725f83e5d1d74c22a5b  $package" | sha256sum -c -
    tar -xzf "$package" -C "$parent"
    for face in Regular Bold; do
        facefile=$(fc-match -f '%{file}' "Liberation Sans:style=$face")
        [[ -r "$facefile" && "$facefile" == */LiberationSans-"$face".ttf ]]
    done
else
    test "$(uname -sm)" = "Darwin arm64"
    native=arm64
    zip="$parent/c3-macos.zip"
    curl --proto '=https' --proto-redir '=https' -fsSL --retry 3 \
        https://github.com/c3lang/c3c/releases/download/v0.8.7/c3-macos.zip -o "$zip"
    echo "6f2df1182c6c11ffc7f90218568b94cf872a53764e9232e3e464ebd72b91e202  $zip" | shasum -a 256 -c -
    /usr/bin/ditto -x -k "$zip" "$parent"
fi
compiler="$KELVIN_C3_HOME/c3c"
file "$compiler" | grep "$native"
"$compiler" --version
cmake --version
# Capture full output before searching. A short read on a pipe can make
# FFmpeg report a broken pipe even if the requested feature is present.
ffmpeg -hide_banner -filters > "$parent/filters.txt"
ffmpeg -hide_banner -encoders > "$parent/encoders.txt"
grep -w drawtext "$parent/filters.txt"
grep -w librav1e "$parent/encoders.txt"
if [[ $native == arm64 ]]; then
    for font in Arial 'Arial Bold'; do
        test -r "/System/Library/Fonts/Supplemental/$font.ttf"
    done
    export SDKROOT="$(xcrun --sdk macosx --show-sdk-path)"
    test -d "$SDKROOT"
fi
# A bounded build can publish one specified pair. The guest defaults to all six.
if [[ $# == 0 ]]; then set -- 0[1-6]-*; fi
for subject in "$@"; do
    [[ "$subject" =~ ^0[1-6]-[a-z-]+$ ]]
    project="$subject/c3"
    echo "Configuring $project"
    cmake -S "$project" -B "$project/build/cmake" -G "Unix Makefiles"
    cmake --build "$project/build/cmake" --target kelvin
    file "$project/build/kelvin" | grep "$native"
    "$project/build/kelvin" diagrams
done
