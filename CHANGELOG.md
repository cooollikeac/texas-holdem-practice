# Changelog

## V1.1 — 2026-11-30 (current)

All changes so far, in one place. Previous versions are not listed separately; everything below is included in V1.1.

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
- Betting chips, in three tiers by size: up to a full pot (small bets, half pot, full pot) is a small scatter of a few chips, about 0.2s; over the pot is a bigger handful scattering, louder and longer; all-in is a unique biggest sound, a whole pile slamming down then scattering and settling. Raises are tiered by the raise amount vs the pot after calling (half-pot / full-pot raises are tier 1, 2x-pot raises are tier 2); any all-in is always tier 3.
- Deal, fold and win sounds unchanged. The sound-effects toggle controls the new sounds as well.

### Install / update
- Runs locally on port 8080, open the page and play, no install, no login.
- Update with one command in the project directory: `./update.sh` (pulls the latest version and restarts; run `chmod +x update.sh` first if needed).
- Public test-project wording in README / install script / repo description: no home device names, no WireGuard, no internal addresses, only the local open method.
