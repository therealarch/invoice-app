#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")"
if [ "$(uname)" = Darwin ]; then
  xcode-select -p >/dev/null 2>&1 || { xcode-select --install; echo "Finish the Xcode tools install, then run this again."; exit 1; }
  if ! command -v node >/dev/null; then
    command -v brew >/dev/null || { echo "Install Node LTS from https://nodejs.org, then run this again."; exit 1; }
    brew install node
  fi
elif command -v apt-get >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y libwebkit2gtk-4.1-dev build-essential curl wget file libxdo-dev libssl-dev libayatana-appindicator3-dev librsvg2-dev
  command -v node >/dev/null || sudo apt-get install -y nodejs npm
else
  echo "Only macOS and Debian/Ubuntu are covered. See https://tauri.app/start/prerequisites/"; exit 1
fi
node -e 'process.exit(parseInt(process.versions.node)>=18?0:1)' || { echo "Node 18 or newer is needed: https://nodejs.org"; exit 1; }
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
if ! command -v cargo >/dev/null; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  . "$HOME/.cargo/env"
fi
npm install
npm run dev
