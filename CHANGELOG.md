# Changelog

All versions are listed in order. The current version is **V1.0**.
Each entry shows what changed from the previous version to this one.

## V1.0 — 2026-11-30 (current, commit 109c416)
- Positions and actions announced in original English: Button, Small Blind, Big Blind, UTG, Middle Position, Hijack, Cut Off; bet / call / limp / fold / check / raise to / all-in.
- Made-hand highlight: the cards forming your made hand get a yellow outline (hole cards + matching community cards); kickers are not highlighted. Pocket pairs highlight both hole cards preflop. Showdown winners highlight the same way.
- Player names read in original English, no Chinese translation (Phil Ivey, Tom Dwan, Daniel Negreanu). Chinese players still read in Chinese. Announcements switch between zh-CN and en-US voice per segment.

## V0.11 — 2026-11-30 (commit 521f850)
- Changed from V0.10: English player names are read in English, not translated to Chinese.

## V0.10 — 2026-11-30 (commit 7594698)
- Changed from V0.9: deleted the pre-recorded voice pack (124 mp3 segments). Announcements go back to Chrome built-in speech (system Simplified Chinese voice). Amounts still read as whole Chinese numbers (e.g. 一万二千五百).

## V0.9 — 2026-11-30 (commit 9a3ed2f)
- Changed from V0.8: numbers are recorded as whole chunks and read as whole numbers, fragment silence trimmed, phrasing more coherent. Made-hand hint added in a yellow box after community cards are dealt, following the Pokerist style.

## V0.8 — 2026-11-30 (commit d34ba8b)
- Changed from V0.7: voice pack re-recorded in Simplified Chinese (100 segments, same warm mid-range voice). All announcements in Chinese: positions, actions, amounts in USD read in Chinese, card ranks/suits in Chinese, foreign players read by Chinese transliterated names.

## V0.7 — 2026-11-30 (commit 3335845)
- Changed from V0.6: avatars added for 31 of 34 players (23 new real photos, cropped to 240×240). Li Chao, Zhu Yue and Chen Hao kept initial-letter avatars because no verifiable photo of them was found. Voice changed to a pre-recorded spliced pack (99 segments).

## V0.6 — 2026-11-30 (commit 84eda89)
- Changed from V0.5: player pool expanded to 34 (10 Chinese / Chinese diaspora + 24 foreign pros). First hand draws 8 at random; each following hand swaps 2–4 players at random. Departing players keep their chips for next time. Voice announces who leaves and who joins. Thinking time randomized: ~20% instant 0.35–0.9s, ~50% 1.1–3s, ~30% 3.2–5.2s, capped at 5.5s; the gold progress bar under the avatar ends exactly when the action is made.

## V0.5 — 2026-11-30 (commit a6a04bf)
- Changed from V0.4: top-left brand changed to “AC德州现金桌”, all GGPoker and “练习赛” wording removed.

## V0.4 — 2026-11-30 (commit 0235364)
- Changed from V0.3: fixed all-in / showdown getting stuck on the next hand, and rebuy doing nothing. Community cards enlarged 52×72 to 68×94, hole cards 34×48 to 44×62, avatars 42px to 56px, table height 480 to 420. Added ./update.sh one-command update.

## V0.3 — 2026-11-30 (commit 7adce0c)
- Changed from V0.2: README and install script rewritten as a test project: no home device names, no WireGuard, no internal addresses, only the local open method.

## V0.2 — 2026-11-30 (commit 03577d9)
- Changed from V0.1: removed internal IP and private descriptions from README and install script; public version contains no private information.

## V0.1 — 2026-11-30 (commit 064fc29)
- First version: 9-player table, GGPoker-style, voice announcements, AI thinking delay. Each player starts with $10,000, blinds $50/$100. Full flow: preflop / flop / turn / river, side pots, all-in, showdown.
