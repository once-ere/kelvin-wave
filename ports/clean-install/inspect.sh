#!/usr/bin/env bash
# The beginner needs a browser. Only this automatic inspection needs Node,
# Playwright, and a virtual graphical display on the Linux cloud image.
set -euo pipefail
cd "$HOME/kelvin-wave"
. "$HOME/.cargo/env"
export RUSTUP_TOOLCHAIN=stable
. .venv/bin/activate
case "$(uname -sm)" in
  'Darwin arm64')
    archive=node-v24.24.0-darwin-arm64.tar.gz
    digest=a729e07b7a04780eaf657544ab0a6d6c25a64a06f835cbc4caf50d9fe4126e14 ;;
  'Linux x86_64')
    sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y xz-utils xauth xvfb file
    archive=node-v24.24.0-linux-x64.tar.xz
    digest=e18f625c59096773a08eabc889e41a9b44a265478ca3ad36441b66f8216dde17 ;;
  *) exit 1 ;;
esac
file .upstream/target/release/posim
for lesson in 0[1-6]-*; do file "$lesson/rust/target/release/${lesson#*-}"; done
tools=$(mktemp -d "$HOME/browser.XXXXXX")
curl -fsSL --retry 3 "https://nodejs.org/dist/v24.24.0/$archive" -o "$tools/$archive"
if [[ "$(uname)" == Darwin ]]; then
  echo "$digest  $tools/$archive" | shasum -a 256 -c -
else
  echo "$digest  $tools/$archive" | sha256sum -c -
fi
tar -xf "$tools/$archive" -C "$tools" --strip-components=1
export PATH="$tools/bin:$PATH"
node --version
npm ci --prefix ports/browser --ignore-scripts --no-audit --no-fund
export PLAYWRIGHT_DOWNLOAD_CONNECTION_TIMEOUT=120000
pw=ports/browser/node_modules/.bin/playwright-core
if [[ "$(uname)" == Darwin ]]; then
  "$pw" install chromium
  display=(caffeinate -di)
else
  "$pw" install --with-deps chromium
  display=(xvfb-run -a -s "-screen 0 1920x1200x24")
fi
# Use one installation and one display at a time. Keep the evidence for
# the other editions even if an earlier edition fails, and fail the job.
result=0
for edition in rust c3 wolframscript; do
  "${display[@]}" node ports/browser/windows-projects.cjs . --native "$edition" || result=1
done
git diff --exit-code --stat
exit "$result"
