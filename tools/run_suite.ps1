# One bot run end to end: start both bot clients, wait until both quit, check the logs.
# e.g.: run_suite.ps1 -ShopLag 6 -Planets ; run_suite.ps1 -TestTags ; run_suite.ps1 -Wish -Slow 4
param([int]$TimeoutSec = 900, [string]$DeckMode = "shared", [int]$ShopLag = 0, [switch]$Planets,
  [int]$HostShopLag = 0, [switch]$Secret, [string]$Tags = "both",
  [string]$Levels = "planets", [double]$Diff = 0.3, [int]$QuitAnte = 2,
  [switch]$TestTags, [switch]$OldNbc, [switch]$Wish, [int]$Slow = 0, [int]$GuestLag = 0, [int]$PackLag = 0, [switch]$Reroll, [int]$Pause = 0, [switch]$Ante, [switch]$OldEase, [switch]$NewRun, [switch]$Orbital, [switch]$Burnt, [switch]$OldTag,
  [int]$Players = 2, [switch]$Net, [int]$CensusMb = 0, [switch]$Give, [switch]$View, [int]$Jokers = 0, [int]$Pad = 0, [switch]$Bank, [switch]$Smods, [switch]$SmodsHostOnly, [string]$HostDeck = "", [string]$GuestDeck = "")
$root = "C:\coop-anything\local"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$deckArgs = @{}; if ($HostDeck) { $deckArgs.HostDeck = $HostDeck }; if ($GuestDeck) { $deckArgs.GuestDeck = $GuestDeck }
& "$here\run_bots.ps1" -DeckMode $DeckMode -ShopLag $ShopLag -Planets:$Planets -Levels $Levels -Diff $Diff -QuitAnte $QuitAnte `
  -HostShopLag $HostShopLag -Secret:$Secret -Tags $Tags -TestTags:$TestTags -OldNbc:$OldNbc -Wish:$Wish -Slow $Slow -GuestLag $GuestLag -PackLag $PackLag -Reroll:$Reroll -Pause $Pause -Ante:$Ante -OldEase:$OldEase -NewRun:$NewRun -Orbital:$Orbital -Burnt:$Burnt -OldTag:$OldTag -Players $Players -Net:$Net -CensusMb $CensusMb -Give:$Give -View:$View -Jokers $Jokers -Pad $Pad -Bank:$Bank -Smods:$Smods -SmodsHostOnly:$SmodsHostOnly @deckArgs
$t0 = Get-Date
Start-Sleep 10
while (Get-Process Balatro -ErrorAction SilentlyContinue) {
  if (((Get-Date) - $t0).TotalSeconds -gt $TimeoutSec) {
    Write-Host "TIMEOUT after $TimeoutSec s, killing clients"
    Get-Process Balatro -ErrorAction SilentlyContinue | Stop-Process -Force
    break
  }
  Start-Sleep 3
}
Write-Host ("duration {0:n0} s" -f ((Get-Date) - $t0).TotalSeconds)
# local windows keep their saves in %APPDATA%\BalatroDuo\P<n>; a network player in its own Balatro folder
function LogOf($k) {
  if ($Net -and $k -eq $Players) { return "$root\bal-appdata\p$k\Balatro\duo_log.txt" }
  return "$root\bal-appdata\p$k\BalatroDuo\P$k\duo_log.txt"
}
$more = @(); for ($k = 3; $k -le $Players; $k++) { $more += LogOf $k }
& "$here\check_logs.ps1" "$root\bal-appdata\p1\Balatro\duo_log.txt" (LogOf 2) -More $more `
  -Mode $DeckMode -ShopLag:($ShopLag -gt 0) -Planets:$Planets -Levels $Levels -HostShopLag:($HostShopLag -gt 0) -Secret:$Secret -Tags $Tags `
  -TestTags:$TestTags -Wish:$Wish -Slow:($Slow -gt 0) -Reroll:$Reroll -Pause:($Pause -gt 0) -Ante:$Ante -NewRun:$NewRun -Orbital:$Orbital -Burnt:$Burnt -Give:$Give -Bank:$Bank
exit $LASTEXITCODE
