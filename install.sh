#!/bin/bash
# Texas Hold'em Practice Game - local one-click start
# Usage: after git clone, run ./install.sh in this directory
# Starts a local static server with python3 on port 8080, and installs an auto-start service
set -e
cd "$(dirname "$0")"
DIR="$(pwd)"
PORT=8080

echo "Directory: $DIR"
echo "Port: $PORT"

if [ -f poker.pid ]; then
  kill "$(cat poker.pid)" 2>/dev/null || true
  rm -f poker.pid
fi
lsof -ti :$PORT | xargs kill 2>/dev/null || true

nohup /usr/bin/python3 -m http.server $PORT --bind 0.0.0.0 --directory "$DIR" > poker.log 2>&1 &
echo $! > poker.pid
sleep 1
if ! curl -sf -o /dev/null "http://127.0.0.1:$PORT/"; then
  echo "Failed to start, see poker.log"
  cat poker.log
  exit 1
fi

PLIST="/Library/LaunchDaemons/com.texas-holdem-practice.plist"
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>com.texas-holdem-practice</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/python3</string>
    <string>-m</string>
    <string>http.server</string>
    <string>$PORT</string>
    <string>--bind</string>
    <string>0.0.0.0</string>
    <string>--directory</string>
    <string>$DIR</string>
  </array>
  <key>RunAtLoad</key><true/>
  <key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>$DIR/poker.log</string>
  <key>StandardErrorPath</key><string>$DIR/poker.log</string>
</dict>
</plist>
EOF
launchctl unload "$PLIST" 2>/dev/null || true
launchctl load "$PLIST"

echo ""
echo "Ready, open:"
echo "  http://127.0.0.1:$PORT/"
echo "Stop: launchctl unload $PLIST ; kill \$(cat poker.pid)"
