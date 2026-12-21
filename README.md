# Balatro Duo

Co-op for [Balatro](https://store.steampowered.com/app/2379780/Balatro/) for 2 to 4 players:
windows on one PC, players over the network, or both at once. Each player has their own run
(money, jokers, deck, shop); the blind score is shared, so everybody's hands add up towards one
target. The host picks blinds, skips and the boss. Made with
[CoOp:Anything](https://github.com/cranebeaker/coop-anything).

*Русский: [package/ПРОЧТИ.txt](package/ПРОЧТИ.txt).*

- Game: Balatro 1.0.1o-FULL (Steam build 17459173), Windows.
- Loader: [Lovely](https://github.com/ethangreen-dev/lovely-injector) 0.9.0 (in the release zip).
  [Steamodded](https://github.com/Steamodded/smods) is not needed; the mod also works with it
  (tested with Steamodded 26.1002.0).
- Text in all 15 languages the game has.

## Install

Download `BalatroDuo-<version>.zip` from [Releases](../../releases), unpack it, close Balatro and
run `Install.cmd` (or `Установить.cmd`). It finds the game in Steam, puts Lovely's `version.dll`
next to `Balatro.exe` and the mod into `%APPDATA%\Balatro\Mods\BalatroDuo`. Saves are not
touched. `Uninstall.cmd` removes both again. Every player needs the same mod version (and the
same Steamodded mods, if any).

Then: main menu -> **CO-OP**.

- **Play together (N windows)**: 2-4 windows on this PC. Host window: mouse and keyboard; the
  other windows: gamepads.
- **Players from other PCs: yes**: the host also waits for friends over the network
  (Radmin VPN, ZeroTier or a LAN; TCP port 22123). A friend uses **Join by address**.

Full player guide with every setting: [package/README.txt](package/README.txt).

## What it does

| Area | What happens |
|---|---|
| Score | Every player's points go into one shared blind score; a player's points reach the others after their own count animation. |
| Blinds | The host selects or skips; the others' wishes show as flags on the host's buttons. Bosses and boss rerolls are shared. |
| Rules (*Game rules...*) | blind difficulty x1-x3, target x number of players, shared or own deck and stake, hand levels (own / planets / all upgrades), skip tags, secret hands |
| Giving (*Sharing and viewing...*) | drag a joker, a consumable or a card (from the hand or the deck window) and hold it over a player's plate to give it; buy a shop joker for another player the same way; a shared bank |
| Viewing | Tab (gamepad: Select) shows a live copy of another player's screen: table, shop, blind screen, open pack, deck |
| Steamodded | modded decks work; the players' mod lists are compared on connect; the mod has its own page in Steamodded's Mods list |

## How it works

- `BalatroDuo/lovely.toml` patches a few lines of the game's Lua (hand score, round end,
  deck-out check, main menu button, secret-hand planet pool). Everything else is
  `BalatroDuo/duo.lua` (texts in other languages: `duo_lang.lua`), appended to `main.lua`,
  hooking game functions. `BalatroDuo.json` + `smods.lua` are read by Steamodded only (the
  entry in its Mods list).
- The host listens on TCP port 22123 and relays every message to the other players (one text
  line per message). Extra windows on the host's PC have their own save identity
  (`%APPDATA%\BalatroDuo\P2`..`P4`); a player over the network plays in their normal profile.
- The co-op state (run id, score split of the current round, hands found) is stored in the
  game's own save (`G.GAME.duo`), so **Continue** works after a crash or restart.
- Development notes, root causes and every bug found: the
  [CoOp:Anything write-up](https://github.com/cranebeaker/coop-anything/tree/main/games/balatro).

## Tests

Bot clients play real games against each other (`--duo-bot`); a flight recorder log on each
side (`duo_log.txt`) is compared by `tools/check_logs.ps1`. Run on Windows PowerShell 5.1;
Steam must be running (the game quits at start without it).

| Script | What it does |
|---|---|
| `tools/run_suite.ps1` | one bot game and its checks. `-Players 2..4`, `-Net` (the last player joins over the LAN address), `-Give` (jokers, a consumable, a hand card and a deck-window card given through the plates), `-Bank` (shared bank, a joker bought for the host, a hand whose money lands 5 s late), `-View` (screen copies, with `-TestTags -PackLag 15` also an open Tarot pack seen from the blind screen), `-Smods` (Steamodded in every profile), plus the older `-ShopLag`, `-Planets`, `-Secret`, `-TestTags`, `-Wish`, `-Slow`, `-DeckMode own`, `-PackLag`, `-Reroll`, `-Pause N`, `-Ante`, `-NewRun` |
| `tools/run_all.ps1` | the older scenario list in one go (~60 min) |
| `tools/run_bots.ps1` | starts the bot windows only; `-Jokers N`, `-Pad N` (gamepad mode), `-SmodsUi` (opens Duo's page in Steamodded's Mods list) |
| `tools/run_restart.ps1` | kills the host, a guest or both mid-run and restarts them |
| `tools/lang_test.ps1` | switches the game language and screenshots the CO-OP menus |
| `tools/vote_shot.ps1` | takes a screenshot when a given line appears in a log |
| `tools/win_test.ps1` | window placement across restarts |

Results for 0.8.2 (2026-12-11 and 2026-12-21), two windows:

| Run | Checks |
|---|---|
| `-Bank` | 50/50, money equal at every blind pick, no correction from the host's total. With the 0.8.1 behaviour put back the same run fails: `BANK fix 4 -> 7 / 10 -> 7 / 23 -> 26 / 29 -> 26` |
| `-Give` | 46/46 |
| `-View -TestTags -PackLag 15` | 41/41, screenshot of the pack copy matches the host's own screen |
| `-Smods -View` | 39/39 |
| `lang_test.ps1` | all 15 languages load, menus fit |

0.8.1 (score races): Fast Score installed with its own workarounds off, 4 runs, 39/39 each;
plain 2 windows and 2 windows `-Net` 39/39. Not covered by bots: a real gamepad on a given
joker, real mouse drags, Steamodded over the network.

The scripts expect this layout (paths are at the top of each script):
`C:\coop-anything\local\bal-test` (a copy of the game folder with Lovely), `...\balatro-duo\BalatroDuo`
(this mod), `...\bal-appdata\` (test profiles, the scripts redirect `APPDATA` there),
`...\bal-save-backup` (a copy of `settings.jkr`, `1\profile.jkr`, `1\meta.jkr`) and, for
`-Smods`, an unpacked Steamodded in `...\dl-smods-26.1002.0\src`.

Build the player zip: `tools/build_package.ps1` (downloads Lovely 0.9.0 from its release page,
checks SHA-256 `40b994a0...1f7`, writes `dist/BalatroDuo-<version>.zip`).

## Known issues / not tested

- Hand levels: one playtest saw a player with many jokers end up with higher hand levels.
  With "Hand levels: shared: planets" (the default) only planets are shared, so Space Joker,
  Burnt Joker and the like level only their owner. Not reproduced otherwise.
- Copied blind targets in the view leave out the "target x players" multiplier.
- The deck window copy in the view is built once and does not refresh.
- Antes above 2 are covered by playtests only.

## License

MIT, see [LICENSE](LICENSE). Lovely (bundled in the release zip) is MIT, © Ethan Green
([package/files/LOVELY-LICENSE.md](package/files/LOVELY-LICENSE.md)).
Balatro is © LocalThunk / Playstack; no game files are included.
