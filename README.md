# Texas Hold'em Practice Game

Test project. Web-based Texas Hold'em practice game, 9-player table, GGPoker-style. Play against 8 AI opponents: Sia the Bot, Tan Xuan, Alan Keating, Daniel Negreanu, Phil Ivey, Phil Hellmuth, Doyle Brunson, Tom Dwan.

- Each player starts with $10,000 in chips, blinds $50/$100
- Full flow: preflop / flop / turn / river, side pots, all-in, showdown, rebuy when busted
- Every bet is announced by voice: position + player + action + amount in USD, for example "Cut Off, Tom Dwan, call 100 USD"
- AI players think for about 2.2-6.5 seconds before acting, with a thinking progress bar
- Voice announcements prefer the most natural Chinese voice available on the device, voice and sound effects can be toggled separately
- Open the page and play, no install, no login

## Run locally

```bash
git clone https://github.com/cooollikeac/texas-holdem-practice.git
cd texas-holdem-practice
./install.sh
```

Then open:

- http://127.0.0.1:8080/

`install.sh` starts a local static server with python3 on port 8080, and installs an auto-start service so it resumes after restart.

## Update

```bash
./tnhupdates
```

Pulls the latest version and restarts the server, no reinstall needed. (`./update.sh` still works as well.)

Stop:

```bash
launchctl unload /Library/LaunchDaemons/com.texas-holdem-practice.plist
kill $(cat poker.pid)
```
