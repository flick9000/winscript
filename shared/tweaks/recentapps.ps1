Write-Host '-- Hiding Recently Added Apps in the Start Menu' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Start' -Name 'ShowRecentList' -Value 0
