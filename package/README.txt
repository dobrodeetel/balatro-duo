BALATRO DUO 0.8.2 — co-op for 2-4 players: windows on one PC and over the network
==================================================================================
(Русский: ПРОЧТИ.txt)

What it is
----------
Two Balatro windows. Each player has their own run: own money, jokers,
deck and shop. Only the blind score is shared: both players' points add up,
and the blind is beaten when the shared score reaches the target.
Blinds, skips and the boss are picked by the host (the window where
"Play together" was pressed).

New in 0.8.2
------------
- Shared bank: money no longer jumps. With a hand full of jokers the second player's
  money used to go up and then back to the host's. A hand's money lands during the
  count, and the check against the host's total now waits until all of it has landed.
  Money from another player now lands at once.
- A joker (or another card) given while the receiver had the deck window, the view or a
  menu open can now be reached and sold with a gamepad as usual.
- Watching another screen: an open Tarot, Planet or Spectral pack now looks the way it
  does for that player, even if you are in the shop or on the blind screen yourself
  (the pack cards used to hide behind the hand).
- Every new text since 0.7 (network, giving, bank, view, mods) is translated into all the
  game's languages. Before, languages other than Russian and English showed it in English.
- With Steamodded the mod now has its own entry in the Mods list: name, description in the
  game's language and a Config tab with a button to the CO-OP menu. Without Steamodded
  everything works as before.

New in 0.8.1
------------
- Fixed two rare bugs that could make the players' blind scores differ: the other
  player's points were lost when they arrived just before the round ended, and the round
  could close while the other player's hand was still on its way. It happened most with
  mods that speed up scoring (Fast Score, Handy, Talisman).
- So after a winning hand the round now closes up to a second later: the mod waits to
  see whether another player is playing a hand.

New in 0.8.0
------------
- Works together with Steamodded (tested with Steamodded 26.1002.0 and Lovely 0.9.0).
  Modded decks are picked as usual and the other players get the same deck.
- On connecting the mod compares the players' Steamodded mod lists. If they differ, a
  message says what you are missing and what the other player is missing. Everybody
  needs the same mods.

Installing Steamodded and mods
- Balatro Duo already installs Lovely, don't install it again.
- Steamodded: download the "Source code" zip from
  https://github.com/Steamodded/smods/releases, unpack it and put the whole folder into
  %APPDATA%\Balatro\Mods (any folder name, e.g. smods). It holds version.lua, src,
  lovely and so on.
- Any other mod goes in its own folder in
  %APPDATA%\Balatro\Mods, next to BalatroDuo and lovely.
- Every player needs the same set of mods.

New in 0.7.8
------------
- Cards can be given straight from the deck. Open your deck (click the deck pile or Run
  Info) and drag any card: the players' plates show up over the deck window. Hold the card
  over a plate and it leaves your deck (wherever it is: deck, hand, discard pile) for that
  player's deck. Works in the shop, on the blind screen and in a round, not while a hand
  is being scored. Same setting: "Giving cards from the hand: allowed / not allowed".

New in 0.7.7
------------
- The deck in another player's screen view (the Deck button, D / Y) now shows in the game's
  own deck window: by suit, how many of each rank, face cards and so on. It is built once
  when opened and does not change while they play.
- Giving consumables: drag a Tarot/Planet/Spectral card from your slots to a player's plate.
  Setting "Giving consumables": not allowed / if there is room / always.
- Giving cards from the hand: during a round drag a hand card up to a player's plate; it
  leaves your deck and goes into theirs. Setting "Giving cards from the hand": allowed / not
  allowed. (Dragging a card sideways to sort the hand shows no plates.)
- Fixed: viewing another player's screen marked every joker shown as "you already have it",
  so those jokers stopped showing up in your shop. Not any more; old saves are repaired by
  themselves when you enter a shop.

New in 0.7.6
------------
- Shared bank (CO-OP -> "Sharing and viewing..." -> "Shared bank: yes"; off by default). All
  players share one amount of money. The game's rules don't change: each player still earns
  the blind reward, hands and interest (on the shared amount) and pays for their own buys,
  it all goes into the bank. E.g. $25 in the bank, three players each get $5 interest:
  $15 comes in. If someone's number drifts (a lost message, a restart), after 3 quiet
  seconds everybody takes the host's amount.
- Buying a joker for another player. In the shop drag a joker from the shelf and hold it
  over a player's plate (it shows the price and their slots): the joker goes to them and
  the price is taken from you (or the shared bank) once they have it. Their room counts as
  for giving. Setting "Buying jokers for others": not allowed / if there is room / always
  (default: if there is room). The plates show up only once the joker has been moved.
- The copy of another player's screen shows what they picked: a shop card (joker, pack,
  voucher), a pack card, a hand card or a joker to sell lifts and bounces.

New in 0.7.5
------------
- Fixed the frame rate dropping (close to zero) over a long session. The game keeps a list
  of every object of the current run and searches it on every removal. Removed objects
  stayed in it (some because of the mod's own old sweep): after 2 hours tens of thousands
  of dead objects and 200+ MB of memory, every removal slower. The mod now drops removed
  objects from that list every 10 seconds.
- Fixed a crash when viewing another player's screen while they leave the shop.
- Fixed the own table vanishing after viewing another screen (only going to the menu helped).
- The Select / Skip buttons on a copied blind screen can no longer be pressed (they could
  act on your own game).
- A Negative joker can be bought even with more jokers than the limit (e.g. 20/5 after
  giving jokers with "always").

New in 0.7.4
------------
- Viewing another player is now a copy of their screen: your table hides and theirs
  stands in the same places - the game's left panel (hands, discards, money, ante, round,
  the hand and its score while counting), their jokers and consumables, the deck with its
  count, hand, played cards, the shop, the blind screen and packs - as in their game.
- Moves are repeated: a card they pick rises, played cards fly to the middle, discards
  fly off, new cards come from the deck, jokers move. The card-by-card score count is not
  replayed: its numbers show in the left panel.
- Keys: Tab / Select - next player (after the last one, your own game), D / Y - their
  whole deck (again - back), Esc / B - close. Hover a card to read it.

New in 0.7.3
------------
- Viewing the other players' screens. Tab (gamepad: Select/Back) opens a big window with
  the next player's game: jokers and consumables, money, hands, discards, ante, and what
  they see right now - the blind screen (blinds, targets, tags), the round (hand, played
  cards, their score), the shop (what is for sale), an open pack. Hover a card with the
  mouse or the gamepad to read its text as usual.
- Each Tab shows the next player; after the last one the window closes (host: P2 -> P3 ->
  own game; P2: host -> P3 -> own game). Esc / B closes at once. While it is open the own
  game waits, as under a menu.
- "Deck" in the window shows the player's whole deck by suit, "Table" goes back.
- The window updates by itself; a player only sends its table while someone watches.
- CO-OP menu: "What is shared..." is now "Game rules..." (difficulty, target, deck, hand
  levels, tags, secret hands) and "Sharing and viewing..." (giving jokers and the new
  "Viewing screens: allowed / not allowed").

New in 0.7.2
------------
- Giving jokers to another player. Pick up a joker (mouse, or the gamepad with A held) and
  move it down: under the joker row the other players' plates appear ("host", "P2"...)
  with their free slots. Hold the joker over a plate for about a second until it fills
  ("let go!"), then let go. Let go earlier or elsewhere and the joker stays, so
  rearranging jokers never sends one by accident.
- Works in the shop, on the blind screen and in a round while choosing cards. Not while a
  hand is counting or while the receiver has a pack open ("busy").
- The whole joker moves: edition, stickers, what it has built up. Rental and a
  Perishable's rounds left stay. A Negative joker always fits. What the joker changes for
  its owner (e.g. Juggler's +1 hand size) moves to the receiver.
- The giver's joker goes only once the receiver has taken it: a dropped connection never
  loses or doubles it. Until then it can't be sold.
- Setting "What is shared..." -> "Giving jokers" (the host picks): not allowed / if there
  is room (no Eternal) / if there is room (Eternal too) / always.
- Fixed: when a friend over the network joined before the host's own windows opened
  ("Play together"), the windows on the host's PC did not open.
- Fixed: after a pack (e.g. from a skip tag) the blind screen did not show the vote flags
  cast while you were in the pack.
- Status bar: each player's score in their colour (as their flag) and with a colon:
  "you: 500   host: 400   P3: 222".

New in 0.7.1
------------
- Votes for a blind show on the blind screen itself: coloured flags of the players who
  want it over the "Select" button and next to "Skip" ("you", "host", "P2", "P3").
  Everybody sees every vote, not only the host.
- A vote no longer disappears after 30 seconds: it stays until that blind is played or
  skipped. A host coming back from the shop sees the votes cast meanwhile.
- Status bar with 3-4 players: each player's score ("you 500 · host 400 · P3 300"); on the
  blind screen everybody who is not ready yet and where they are ("Not ready yet: P3
  (shop), host (shop)"). Guests see it too, not only "Waiting for the host to pick".
- Fixed: other players' skip tags fired only ~5 seconds after a skip when two players'
  tags arrived close together.
- The CO-OP menu no longer lists this PC's addresses.
- Frame drop in the gamepad window: in that window's log Lua memory grew to 300 MB in 2
  hours (85 MB on the host). The cause is not found yet. Past 200 MB the mod now writes
  CENSUS lines to the log every 20 minutes (what holds the memory); the game may freeze
  for a second or two then. If the frame rate drops again, send that window's duo_log.txt.

New in 0.7.0
------------
- 2 to 4 players: windows on one PC, players over the network, or both at once.
- CO-OP menu:
  - "Play together (N windows)" with "Windows on this PC": 2, 3 or 4. The host opens
    the other windows itself. With 3-4 windows they go on screen quarters.
  - "Players from other PCs: yes": the host also waits for friends over the network.
    That is "split + network": e.g. 2 windows on your PC and a third player at a friend's.
  - "Host: network players only": one window on your PC, everybody else over the network.
  - "Join by address": for the friend. Type the host's IP (or "Paste") and press "Join".
  - "Windows and gamepads...": gamepads, host window side, window layout (these used to
    be in the CO-OP menu itself).
- A host with "Players from other PCs: yes" sees its address in the CO-OP menu
  ("Address for friends: 26.x.x.x ..."). 26.x.x.x is Radmin VPN.
- "What is shared..." -> new "Target x number of players": "yes" also multiplies the
  blind target by the number of players. Default "no"; the other settings are unchanged.
- Under your own tag on the blind screen: the other players' tags (up to three, labelled
  "Player 2", "Player 3"...).
- Status bar: "Shared score ... (you + others)", "Player 3 is still in the shop", each
  player's wish ("Player 2 wants to: SELECT ...").
- The extra windows' saves are in one folder now: %APPDATA%\BalatroDuo\P2, P3, P4. The
  old second-window folder (%APPDATA%\BalatroDuoP2) is copied over on the first start;
  delete it afterwards if you like. A player over the network plays in their normal profile.
- New menu texts are in Russian and English; the other languages show them in English
  (translated in 0.8.2).

Playing over the network (Radmin VPN)
-------------------------------------
1. Everybody installs Radmin VPN and joins the same network.
2. Everybody has the same mod version and their own copy of the game.
3. Host: CO-OP -> "Players from other PCs: yes" -> "Play together (N windows)" (if the host
   also has players in windows) or "Host: network players only". Windows asks about the
   firewall: allow access (private and public networks).
4. The host reads its address (26.x.x.x) in the CO-OP menu and tells the friends.
5. Friend: CO-OP -> "Join by address" -> type it -> "Join". With a shared deck the host's
   run starts on the friend's side by itself.
6. Port: 22123 (TCP). If a friend can't connect: check both are in the Radmin network and
   can ping each other, and that the host's Windows firewall lets Balatro in.

New in 0.6.5
------------
- Fixed: a partner's tag copied by your Double Tag (e.g. Orbital Tag) did not fire:
  +3 levels instead of +6.
- Fixed: when one player entered a blind later while the other's hand was still
  counting, those points could be counted twice for the late one.
- Burnt Joker level ups reach the partner with "Hand levels: shared: all upgrades".
  With "shared: planets" (the default) only planets are shared.

New in 0.6.4
------------
- Fixed: a secret hand (e.g. Five of a Kind) found in the previous run showed up in
  the next run of the same session: in Run Info, its planet in shops and packs, the
  Orbital Tag. The partner stayed in the old run for a moment and sent it again. The
  message now says which run it belongs to.

New in 0.6.3
------------
- Fixed: the partner's points could vanish from the shared score. When counting
  your own hand took longer than 20 seconds (the game paused or a menu open during
  the count, a long joker chain), points the partner scored meanwhile were
  overwritten. The two screens then disagreed: one side won the blind, the other
  lost the run.
- The "Shared score ... (you + partner)" line stays on screen after the round
  ends, until the shop opens.
- The blind screen shows the partner's skip tag under your own ("Partner's tag";
  hover it for the description). Handy when a friend plays over Parsec and only
  sees their own window.
- Hieroglyph / Petroglyph (-1 ante): the ante is shared, both go back. The buyer
  pays and loses the hand or discard; the partner's ante follows for free
  ("Partner moved the ante back..."). Before, the buyer went back alone and the
  blind alignment moved it forward again at once: the voucher was wasted.
- The guest can open the Play menu to look at decks, stakes and challenges.
  Only the host can start or continue a run from it.
- The partner's Orbital Tag shows which hand it levels (it said "[poker hand]").
- Once a minute the log gets a PERF line (frames per second, frame time, memory).
  If a window gets slower over time, send that window's duo_log.txt.
  When the game update takes over 6 ms a frame, every 5 minutes the mod samples
  for 5 s which game functions take the time (PROF lines).
- Fixed: the gamepad window lost frames over a long session (60 down to 20 in two
  hours). The game itself leaks there: in gamepad mode the Buy / Sell / Use buttons under
  a card leave their UI elements behind, and the game updated all of them every frame
  (up to 8000). Every 10 s the mod takes them out of the update (LEAK line in the log)
  and also closes two more of the game's leaks (blind particles, the Cash Out button).
  A 107-minute playtest after that stayed at 60 fps.

New in 0.6.2
------------
- Fixed: when both players got a pack tag from a skip (e.g. two Charm Tags), the
  guest could open both packs at once. Packs now open one after another on both sides.
- Boss rerolls work from both windows: the Director's Cut / Retcon button (costs
  $10 to whoever presses it) and Boss Tag. The partner gets the same new boss for free
  ("Partner rerolled the boss: ...").

New in 0.6.1
------------
- When the guest presses "Skip", the host's Skip button and that blind's tag
  now pulse too (before, only "Select" did).
- The mod's text is translated into every language the game has: English,
  Russian, German, French, Spanish, Italian, Portuguese, Polish, Dutch,
  Indonesian, Japanese, Korean, Chinese (simplified and traditional). It follows
  the game's language setting.
- While a menu is open, the co-op status bar is drawn at the bottom of the
  screen instead of over the menu title.
- The installer talks Russian on a Russian Windows and English elsewhere.
  Install.cmd / Uninstall.cmd are the same as Установить.cmd / Удалить.cmd.

Updating
--------
No need to uninstall the old version. Close both Balatro windows, unpack the
archive and run Install.cmd: it replaces the mod folder, version.dll stays.
A run started on 0.5.0 or older cannot be continued together (its save has no
co-op state): start a new run. Runs from 0.6.0 continue fine.

Install
-------
1. Close Balatro.
2. Double-click Install.cmd. It finds the game in Steam and:
   - puts version.dll (the Lovely 0.9.0 mod loader) next to Balatro.exe;
   - puts the mod folder into %APPDATA%\Balatro\Mods\BalatroDuo.
   Saves are not touched. An older version of the mod is replaced.
3. Start Balatro from Steam as usual.
   A black loader console flashes for a second or two; the mod hides it.
   To keep it (for debugging), start the game with --duo-console.

How to play
-----------
1. Main menu -> CO-OP -> "Play together (2 windows)". A second window opens.
2. Host window: mouse and keyboard. Guest window: gamepad #1.
   Change it in the CO-OP menu ("Gamepad #1 drives").
3. CO-OP menu settings (only the host changes them, the guest sees them):
   - Gamepad #1 drives: the guest window / the host window;
   - Host window (mouse): right or left (for screen halves);
   - Windows on start:
       "as they were": each window opens the way you left it: fullscreen or
         borderless on the same monitor (that is the game's own setting:
         Options -> Video), windowed at the same spot; on the very first start
         the windows go to the two screen halves;
       "screen halves": always put the windows on two halves of the monitor.
   - "What is shared..." submenu:
       Blind difficulty: x1 ... x3 (the blind target is multiplied by it);
       Deck and stake: "shared": the host starts the run and the guest's run
         starts by itself with the same deck and stake; "each their own":
         each player picks;
       Hand levels:
         "each their own": as in the normal game;
         "shared: planets": a Planet card (and Black Hole) levels the hand up
           for both (default);
         "shared: all upgrades": also jokers and tags that level hands
           (Space Joker, Burnt Joker, Orbital Tag).
       A level-down by the boss The Arm is never passed on: each player plays
       against their own boss.
       Skip tags:
         "both tags to both" (default): each player gets their own tag and the
           partner's; Double Tag copies the partner's tag like any other;
         "each their own": as in the normal game.
       Secret hands:
         "shared" (default): a secret hand one player finds shows up for both,
           and its planet can turn up for both;
         "each their own": as in the normal game.
4. Each window has a bar at the top: the shared score, how much you and your
   partner put in, and what is being waited for (at the bottom while a menu
   is open).
5. The guest can press Select or Skip too: the host then sees
   "Partner wants to: SELECT <blind>" (or SKIP) and that button pulses on the
   host's screen. The host still decides.

Two monitors
------------
In each window: Options -> Video -> pick the monitor and the mode (Fullscreen
or Borderless) -> Apply. The mod remembers it (each window has its own
settings), and after a restart the windows open there again.

Crashes and continuing
----------------------
The co-op state (run id, score of the current round, hands the partner found)
is kept in the game's own save, so Continue works for both windows.
- The guest window crashed: nothing to do. After 10 seconds the host opens
  the guest window again and it continues the run.
- The host window crashed: start Balatro from Steam, CO-OP -> "Play together".
  No new guest window opens, the old one reconnects. The host continues the
  same run by itself once the main menu is up (about 20-25 seconds).
- Both closed: the host presses "Play together", then Play -> Continue; the
  guest continues by itself.
- Don't open a second window from Steam while the first one runs: it would
  open with the host's profile, not the guest's. Only the host opens the guest.
While the partner is gone (crashed, restarting), the round doesn't end: if you
are out of hands, the mod waits for the partner for up to 90 seconds.
If one window saved earlier than the other (say one round behind), it catches
up on the blind screen: ante, round, which blinds are done, and the boss. If the
partner is already playing a blind, the one behind goes into the same blind and
the points add up. Nobody is moved backwards.

End of a blind
--------------
- Shared score reached: whoever isn't animating waits, whoever is finishes
  the animation. Then both go on.
- One player out of hands: waits for the partner (input stays free; only
  Play is off).
- Both out of hands and the score not reached: both lose.
- The partner is behind (restarting, or continued an older save): it is
  waited for up to 2 minutes and joins this blind. The partner is already past
  this round: the round ends without it after a few seconds.

Second window profile
---------------------
The extra windows keep their saves apart: %APPDATA%\BalatroDuo\P2, P3, P4
(before 0.7.0 the second window used %APPDATA%\BalatroDuoP2).
On its first start your profile is copied there (unlocked decks and so on).

If something goes wrong
-----------------------
Logs:
  window 1: %APPDATA%\Balatro\duo_log.txt and duo_log_prev.txt
  windows 2-4: %APPDATA%\BalatroDuo\P2 (P3, P4)\duo_log.txt and duo_log_prev.txt
  a player over the network: %APPDATA%\Balatro\duo_log.txt on their PC
  loader:   %APPDATA%\Balatro\Mods\lovely\log\
duo_log.txt is the current start, duo_log_prev.txt the one before (after a
crash and restart, that one has the log up to the crash). If the game shows
"Oops! Something went wrong", take a photo of the error text.

Uninstall
---------
Close Balatro, double-click Uninstall.cmd. It removes version.dll and the mod
folder; the game is back to normal. The second window's profile
(%APPDATA%\BalatroDuo, the old %APPDATA%\BalatroDuoP2) stays; delete it by hand if you like.

Not tested yet
--------------
- a gamepad in the window that doesn't have focus (button presses);
- antes above 2, the Mr. Bones joker;
- continuing and catching up were tested with bots on antes 1-2, not yet at
  high antes or with people;
- shared hand levels switched on in the middle of a run (levels gained before
  are not passed on).
