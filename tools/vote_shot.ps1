# Screenshot of the vote flags: waits until the host bot sees a guest's wish on its blind
# screen, makes the host window 1100x800 (the VM screen is too flat for the whole blind
# panel), brings it forward and saves local\bal-shots\votes-<n>.png. Run next to run_bots.ps1 -Wish.
param([int]$Shots = 2, [int]$TimeoutSec = 400, [string]$Pattern = 'BOT sees wish', [string]$Name = 'votes', [int]$DelayMs = 1800, [string]$Who = '--duo-host', [string]$LogPath = '')
$root = "C:\coop-anything\local"
$log = "$root\bal-appdata\p1\Balatro\duo_log.txt"
if ($LogPath) { $log = $LogPath }
$sig = '[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h); [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr a, int x, int y, int cx, int cy, uint f);'
Add-Type -MemberDefinition $sig -Name W2 -Namespace U2 -ErrorAction SilentlyContinue
$t0 = Get-Date
$seen = 0
while (((Get-Date) - $t0).TotalSeconds -lt $TimeoutSec -and $seen -lt $Shots) {
  Start-Sleep -Milliseconds 300
  if (-not (Test-Path $log)) { continue }
  $n = @(Select-String -Path $log -Pattern $Pattern).Count
  if ($n -gt $seen) {
    $seen = $n
    $h = Get-CimInstance Win32_Process -Filter "Name='Balatro.exe'" | Where-Object { $_.CommandLine -like "*$Who *" }
    if (-not $h) { break }
    $p = Get-Process -Id $h.ProcessId
    [U2.W2]::SetWindowPos($p.MainWindowHandle, [IntPtr]::Zero, 0, 0, 1100, 800, 0x0040) | Out-Null
    [U2.W2]::SetForegroundWindow($p.MainWindowHandle) | Out-Null
    Start-Sleep -Milliseconds $DelayMs
    & "$root\balatro-duo\tools\screenshot.ps1" -Out "$root\bal-shots\$Name-$seen.png"
    "shot $seen"
  }
}
