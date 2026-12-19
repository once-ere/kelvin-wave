#!/usr/bin/env bash
# Run in a new Ubuntu Minimal virtual machine as its ordinary login user.
set -euo pipefail
test "$(id -u)" != 0
test "$(uname -sm)" = 'Linux x86_64'
test "$(systemd-detect-virt)" = kvm
. /etc/os-release
test "$VERSION_ID" = "$1"
echo "VERSION=\"$VERSION\""
echo "Before installation"
uname -a
python3 --version
dpkg-query -W -f='${binary:Package}\t${Version}\n' > "$HOME/before.tsv"
for cmd in cc gcc clang c++ g++ ld as make cmake git rustup rustc cargo pip pip3 jupyter jupyter-lab posim ffmpeg ffprobe node npm; do
  if command -v "$cmd"; then echo "Unexpected preinstalled tool $cmd"; exit 1; fi
  echo "ABSENT $cmd"
done
for package in build-essential libc6-dev python3-dev python3-pip python3-venv; do
  if dpkg-query -W -f='${Status}' "$package" 2>/dev/null | grep -q 'install ok installed'; then
    echo "Unexpected preinstalled package $package"; exit 1
  fi
  echo "ABSENT $package"
done
for path in .cargo .rustup .venv .jupyter .local/share/jupyter .cache/pip kelvin-wave; do
  test ! -e "$HOME/$path" && test ! -L "$HOME/$path" || exit 1
  echo "ABSENT ~/$path"
done
echo "PASS empty development environment"
# The guide asks the reader to confirm installation. -y supplies that answer.
sudo apt update
sudo env DEBIAN_FRONTEND=noninteractive apt install -y build-essential ca-certificates curl git python3 python3-venv python3-pip ffmpeg fonts-liberation
# Identify each executable's processor architecture in the installation record.
if ! command -v file >/dev/null; then sudo apt-get install -y file; fi
git --version
python3 --version
ffmpeg -version | sed -n '1p'
cc --version | sed -n '1p'
ld --version | sed -n '1p'
dpkg-query -W -f='${binary:Package}\t${Version}\n' > "$HOME/after.tsv"
