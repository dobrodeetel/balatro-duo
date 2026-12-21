# Deploy BalatroDuo into two isolated test profiles and start two bot clients.
# Saves go to local\bal-appdata\p1|p2 (APPDATA redirected), never to the real profile.
#   -ShopLag N : the guest stays N s longer in each shop; the host clicks the real select button early
#   -Planets   : host uses Pluto then Black Hole, guest uses Neptune (hand level sharing)
#   -Levels    : off | planets | all
#   -HostShopLag N : the host stays N s longer in each shop (guest reaches the blind screen first)
#   -Secret    : the guest "finds" Five of a Kind, the host checks Planet X is in its pool
#   -Tags      : both | own
#   -TestTags  : both start with a Double Tag, Small blind of ante 1 gives a Charm Tag, bots skip it
#   -OldNbc    : 0.5.0 behaviour for a received pack tag (fires at once), to reproduce the crash
#   -Wish      : the guest presses the real select button on each blind; the host waits for it
#   -Slow N    : the guest waits N s before each hand (the host runs out of hands first)
#   -Only host|guest : (re)start only that window, keep the other and the deployed mod
#   -Continue  : the host bot continues its saved run instead of starting a new one
#   -PackLag N : bots stay N s in each booster pack (like a person picking cards)
#   -Pause N   : the host pauses the game N s while its own hand counts (round 2 on)
#   -OldEase   : 0.6.2 score count handling (20 s cap, overwritten points), to reproduce the bug
#   -Profile   : sample the game with the LuaJIT profiler every 5 minutes (PROF lines in the log)
#   -Jokers N  : bots fill up to N joker slots with random jokers in each shop
#   -Pad N     : in each shop, move a joker N times with the gamepad (A held + D-pad)
#   -NewRun    : at the end the host starts a second run in the same session (the guest follows)
#   -Orbital   : guest Small tag Orbital + a Double Tag, host Small tag Double; host skips Small at ante 1
#   -Burnt     : the guest gets a Burnt Joker and discards first each round (use with -Levels all)
#   -Ante      : host uses Hieroglyph at ante 2, then the guest uses Petroglyph at ante 2
#   -TwoWindows: start only the host, with "Play together" (the host opens the guest window itself)
#   -Players N : 2..4 players; players 3 and 4 are more local windows (p3, p4)
#   -Give      : first shop: guest gives the host a rented Juggler, host gives the guest an Egg via the plates
#   -Net       : the host listens on every network; the last player joins over the LAN address
#                like a friend on another PC (own save folder, no --duo-guest)
param([switch]$Smods, [switch]$SmodsHostOnly, [double]$Diff = 1, [int]$QuitAnte = 3, [int]$Speed = 4, [switch]$NoBot,
  [string]$DeckMode = "shared", [string]$HostDeck = "b_blue", [string]$GuestDeck = "b_yellow", [int]$Stake = 2,
  [int]$GuestLag = 0, [int]$ShopLag = 0, [switch]$Planets, [string]$Levels = "planets",
  [int]$HostShopLag = 0, [switch]$Secret, [string]$Tags = "both",
  [switch]$TestTags, [switch]$OldNbc, [switch]$Wish, [int]$Slow = 0, [string]$Only = "", [switch]$Continue, [switch]$TwoWindows,
  [int]$PackLag = 0, [switch]$Reroll, [int]$Pause = 0, [switch]$Ante, [switch]$OldEase, [switch]$Profile, [int]$Jokers = 0, [int]$Pad = 0, [switch]$NewRun, [switch]$Orbital, [switch]$Burnt, [switch]$OldTag,
  [int]$Players = 2, [switch]$Net, [int]$CensusMb = 0, [switch]$Give, [switch]$View, [switch]$Bank, [switch]$SmodsUi)
$root = "C:\coop-anything\local"
$exe = "$root\bal-test\Balatro.exe"
$mod = "$root\balatro-duo\BalatroDuo"
if (-not $Only) {
  Get-Process Balatro -ErrorAction SilentlyContinue | Stop-Process -Force
  Start-Sleep 1
  foreach ($p in @("p1", "p2", "p3", "p4")[0..($Players - 1)]) {
    $mods = "$root\bal-appdata\$p\Balatro\Mods"
    New-Item -ItemType Directory -Force $mods | Out-Null
    if (Test-Path "$mods\probe") { Remove-Item "$mods\probe" -Recurse -Force }
    if (Test-Path "$mods\BalatroDuo") { Remove-Item "$mods\BalatroDuo" -Recurse -Force }
    Copy-Item $mod "$mods\BalatroDuo" -Recurse
    # -Smods: Steamodded and the Glass Deck next to Duo; without it they are taken out
    foreach ($m in @("smods", "DuoGlassDeck")) { if (Test-Path "$mods\$m") { Remove-Item "$mods\$m" -Recurse -Force } }
    if ($Smods -and -not ($SmodsHostOnly -and $p -ne "p1")) {
      Copy-Item (Get-ChildItem "$root\dl-smods-26.1002.0\src" -Directory | Select-Object -First 1).FullName "$mods\smods" -Recurse
      Copy-Item "$root/balatro-duo/mods/DuoGlassDeck" "$mods/DuoGlassDeck" -Recurse
    }
  }
}
$bot = @(); if (-not $NoBot) { $bot = @("--duo-bot") }
$common = @("--disable-console", "--duo-diff", "$Diff", "--duo-quit-ante", "$QuitAnte", "--duo-speed", "$Speed",
  "--duo-deck", $DeckMode, "--duo-bot-stake", "$Stake", "--duo-levels", $Levels, "--duo-tags", $Tags) + $bot
if ($ShopLag -gt 0) { $common += @("--duo-test-shop-lag", "$ShopLag") }
if ($Planets) { $common += @("--duo-test-planets") }
if ($HostShopLag -gt 0) { $common += @("--duo-test-host-shop-lag", "$HostShopLag") }
if ($Secret) { $common += @("--duo-test-secret") }
if ($TestTags) { $common += @("--duo-test-tags") }
if ($OldNbc) { $common += @("--duo-test-old-nbc") }
if ($Wish) { $common += @("--duo-test-wish") }
if ($Slow -gt 0) { $common += @("--duo-test-slow", "$Slow") }
if ($PackLag -gt 0) { $common += @("--duo-test-pack-lag", "$PackLag") }
if ($Reroll) { $common += @("--duo-test-reroll") }
if ($Pause -gt 0) { $common += @("--duo-test-pause", "$Pause") }
if ($Ante) { $common += @("--duo-test-ante") }
if ($OldEase) { $common += @("--duo-test-old-ease") }
if ($Profile) { $common += @("--duo-profile") }
if ($Jokers -gt 0) { $common += @("--duo-test-jokers", "$Jokers") }
if ($Pad -gt 0) { $common += @("--duo-test-pad", "$Pad") }
if ($NewRun) { $common += @("--duo-test-newrun") }
if ($Orbital) { $common += @("--duo-test-orbital") }
if ($Burnt) { $common += @("--duo-test-burnt") }
if ($OldTag) { $common += @("--duo-test-old-tag") }
if ($Give) { $common += @("--duo-test-give") }
if ($View) { $common += @("--duo-test-view") }
if ($SmodsUi) { $common += @("--duo-test-smodsui") }
if ($Bank) { $common += @("--duo-test-bank", "--duo-bank", "on") }
if ($CensusMb -gt 0) { $common += @("--duo-census-mb", "$CensusMb") }
$common += @("--duo-windows", "$(if ($Net) { $Players - 1 } else { $Players })")
# the LAN address of this PC (what a friend would type)
$lan = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notmatch '^(127|169\.254)\.' } | Select-Object -First 1).IPAddress
if ($Only -ne "guest") {
  $hostMode = "--duo-host"; if ($TwoWindows) { $hostMode = "--duo-two-windows" }
  $hostWin = "left"; if ($Players -gt 2) { $hostWin = "q1" }
  $hostArgs = @("--mod-dir", "$root\bal-appdata\p1\Balatro\Mods", $hostMode, "--duo-window", $hostWin, "--duo-seed", "HOSTSEED", "--duo-bot-deck", $HostDeck) + $common
  if ($Net) { $hostArgs += @("--duo-bind", "*") }
  if ($Continue) { $hostArgs += @("--duo-test-continue") }
  $env:APPDATA = "$root\bal-appdata\p1"
  Start-Process $exe -WorkingDirectory "$root\bal-test" -ArgumentList $hostArgs
  if ($Only -ne "host" -and -not $TwoWindows) { Start-Sleep 3 }
}
if ($Only -ne "host" -and -not $TwoWindows) {
  for ($k = 2; $k -le $Players; $k++) {
    $p = "p$k"
    $env:APPDATA = "$root\bal-appdata\$p"
    $win = "right"; if ($Players -gt 2) { $win = "q$k" }
    $seed = "GUESTSEED"; if ($k -gt 2) { $seed = "GUESTSEED$k" }
    $who = @("--duo-guest", "--duo-slot", "$k")
    if ($Net -and $k -eq $Players) { $who = @("--duo-join", $lan) }
    Start-Process $exe -WorkingDirectory "$root\bal-test" -ArgumentList (@("--mod-dir", "$root\bal-appdata\$p\Balatro\Mods") + $who + @("--duo-window", $win, "--duo-seed", $seed, "--duo-bot-deck", $GuestDeck, "--duo-test-lag", "$GuestLag") + $common)
    if ($k -lt $Players) { Start-Sleep 2 }
  }
}
