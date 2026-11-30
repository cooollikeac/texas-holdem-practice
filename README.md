# 德州扑克练习游戏（私人练习用，不公开）

网页版，9 人桌，GGPoker 风格。你对 8 个职业牌手 AI：Sia the Bot、谭轩、Alan Keating、Daniel Negreanu、Phil Ivey、Phil Hellmuth、Doyle Brunson、Tom Dwan。

- 每人初始筹码 $10,000，盲注 $50/$100
- 完整流程：翻前 / 翻牌 / 转牌 / 河牌、边池、全下、摊牌比牌，输光可一键补码
- 每次下注语音播报「位置 + 玩家 + 动作 + 金额（美金）」，如「Cut Off 位 Tom Dwan call 100 美金」
- AI 行动前会思考 2.2~6.5 秒，座位下有思考进度条
- 语音自动优先选系统里最自然的中文语音，播报和音效可单独开关
- 打开网页直接玩，不用安装、不用登录

## 在老 Mac 上安装（192.168.50.6）

```bash
cd ~
git clone https://github.com/cooollikeac/texas-holdem-practice.git
cd texas-holdem-practice
./install.sh
```

装好后打开：

- WG 连回家 / 家里局域网：http://192.168.50.6:8080/
- 老 Mac 本机：http://127.0.0.1:8080/

`install.sh` 会用 python3 在 8080 端口起服务，并装一个开机自启 LaunchDaemon（com.ac.poker），重启后自动恢复。

停掉：

```bash
launchctl unload /Library/LaunchDaemons/com.ac.poker.plist
kill $(cat poker.pid)
```
