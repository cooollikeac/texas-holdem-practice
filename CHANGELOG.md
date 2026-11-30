# Changelog

## V1.3 — 2026-11-30 (current)

All changes so far, in one place. Previous versions are not listed separately; everything below is included in V1.3.

### New in V1.3
- Betting sounds fully regenerated (WebAudio, synthesized live, no recordings, no previous chip sounds): three tiers split at a full pot — at or below a full pot is a light, short single point sound; over a full pot is a louder, more noticeable double rising alert; all-in is a serious alert, a low heavy thud followed by three urgent alarm tones. Pure sound effect, not voice. Blinds always use the light tier.
- 16:9 one-screen layout: on a desktop widescreen the whole page fits in one screen height, the table scales to fit, the side panel scrolls internally, and the bet buttons are visible without scrolling. A compact size is used on short screens such as 1366×768.
- Fullscreen button in the top-right corner (⛶ 全屏). Click it to play fullscreen; press ESC to exit, and the button switches to “退出全屏”.

### Game
- 9-player Texas Hold'em table, GGPoker-style, brand “AC德州现金桌” in the top-left. No GGPoker name, no “练习赛” wording anywhere. Version numbers are not shown in the game UI; they live only on GitHub tags / Releases.
- Each player starts with $10,000 in chips, blinds $50/$100.
- Full flow: preflop / flop / turn / river, side pots, all-in, showdown, rebuy when busted.
- Fixed: all-in / showdown used to get stuck on the next hand, and rebuy did nothing. Now the hand-end flag is released on both the showdown path and the fold path.
- UI: community cards 52×72 to 68×94, hole cards 34×48 to 44×62, avatars 42px to 56px, seats widened, table height 480 to 420 with more margin around it. Mobile layout updated the same way.

### Players
- Player pool of 34 (10 Chinese / Chinese diaspora + 24 foreign pros). First hand draws 8 at random; each following hand swaps 2–4 players at random, newcomers take random seats, departing players keep their chips for next time.
- Avatars: 31 of 34 have real photos (240×240). Li Chao, Zhu Yue and Chen Hao keep initial-letter avatars because no verifiable photo of them was found; no one else's photo was used in their place.
- AI thinking time is random: ~20% instant 0.35–0.9s, ~50% 1.1–3s, ~30% 3.2–5.2s, capped at 5.5s. Aggressive players act instantly more often, steady players think longer. The gold progress bar under the avatar ends exactly when the action is made.

### Voice announcements (Chrome built-in voice)
- Every bet is announced: position + player + action + amount. Player swaps are announced (who leaves, who joins), as are flop / turn / river, showdown results and rebuys.
- No pre-recorded voice pack. Announcements use Chrome built-in speech (the device's Simplified Chinese voice). Earlier pre-recorded packs (English, then Simplified Chinese, then whole-number chunks) were tried and removed because they sounded stiffer.
- Amounts are read as whole Chinese numbers (e.g. 一万二千五百), not digit by digit.
- Player names are read in original English (Phil Ivey, Tom Dwan, Daniel Negreanu). Chinese players still read in Chinese. Announcements switch between zh-CN and en-US voice per segment.
- Positions and actions are read in original English: Button, Small Blind, Big Blind, UTG, Middle Position, Hijack, Cut Off; bet / call / limp / fold / check / raise to / all-in.

### Made-hand hint
- After community cards are dealt, a yellow-box hint above the action buttons shows your current made hand, in Chinese + English (e.g. “葫芦 FULL HOUSE · K带Q”, “一对 PAIR · 对K”), plus flush / straight draws when you have not made a big hand yet. It hides when you fold or before the flop.
- The cards forming your made hand get a yellow outline (hole cards + matching community cards); kickers are not highlighted. Pocket pairs highlight both hole cards preflop. Showdown winners highlight the same way, so you can see which cards won.

### Sound effects
- Check: hand knocking on the table (two knuckles, low thud with wooden resonance), replacing the old electronic beep.
- Betting sounds, in three tiers by size (regenerated in V1.3, WebAudio synthesized, no recordings): at or below a full pot is a light, short single point sound; over a full pot is a louder double rising alert; all-in is a serious alert, a low heavy thud followed by three urgent alarm tones. Pure sound effect, not voice. Blinds always use the light tier. The earlier chip-scatter sounds (synthesized chip clacks, then Pixabay recordings 1号/3号) were removed.
- A “ding” alert sounds when it is your turn to act. It follows the sound-effects toggle.
- Deal, fold and win sounds unchanged. The sound-effects toggle controls the new sounds as well.

### Install / update
- Runs locally on port 8080, open the page and play, no install, no login.
- Update with one command in the project directory: `./tnh-update` (pulls the latest version and restarts; run `chmod +x tnh-update` first if needed). Old `./update.sh` still works.
- Public test-project wording in README / install script / repo description: no home device names, no WireGuard, no internal addresses, only the local open method.
