#!/bin/bash
# Texas Hold'em Practice Game - one-line update
# Usage: run inside the cloned repo: ./update.sh
# Pulls the latest version from GitHub and restarts the local server, no reinstall, no re-download of the whole project
set -e
cd "$(dirname "$0")"

# GitHub is slow without a proxy on this machine, use the local SOCKS proxy if it is listening
PROXY_ARGS=""
if (echo > /dev/tcp/127.0.0.1/1407) 2>/dev/null; then
  PROXY_ARGS="-c http.proxy=socks5h://127.0.0.1:1407 -c https.proxy=socks5h://127.0.0.1:1407"
fi

git $PROXY_ARGS pull

# Restart the local server
if [ -f poker.pid ]; then
  kill "$(cat poker.pid)" 2>/dev/null || true
  rm -f poker.pid
fi
lsof -ti :8080 | xargs kill 2>/dev/null || true

PLIST="/Library/LaunchDaemons/com.texas-holdem-practice.plist"
if [ -f "$PLIST" ]; then
  launchctl unload "$PLIST" 2>/dev/null || true
  launchctl load "$PLIST"
  echo "Updated and restarted. Open http://127.0.0.1:8080/"
else
  ./install.sh
fi
