#!/bin/bash
# 德州扑克练习游戏 - 老 Mac 一键安装
# 用法：在老 Mac 上 git clone 后，进目录跑：./install.sh
# 作用：用 python3 在 8080 端口起一个本地静态服务器，并装一个开机自启 LaunchDaemon
set -e
cd "$(dirname "$0")"
DIR="$(pwd)"
PORT=8080

echo "目录：$DIR"
echo "端口：$PORT"

# 1. 停掉已在跑的旧服务
if [ -f poker.pid ]; then
  kill "$(cat poker.pid)" 2>/dev/null || true
  rm -f poker.pid
fi
lsof -ti :$PORT | xargs kill 2>/dev/null || true

# 2. 先在前台验证能起得来，后台跑
nohup /usr/bin/python3 -m http.server $PORT --bind 0.0.0.0 --directory "$DIR" > poker.log 2>&1 &
echo $! > poker.pid
sleep 1
if ! curl -sf -o /dev/null "http://127.0.0.1:$PORT/"; then
  echo "启动失败，看日志："
  cat poker.log
  exit 1
fi

# 3. 开机自启（需要 root，老 Mac 默认就是 root 登录）
PLIST="/Library/LaunchDaemons/com.ac.poker.plist"
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>com.ac.poker</string>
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
echo "好了，打开就能玩："
echo "  家里局域网 / WG 连回家：http://192.168.50.6:$PORT/"
echo "  本机：http://127.0.0.1:$PORT/"
echo "停掉：launchctl unload $PLIST ; kill \$(cat poker.pid)"
