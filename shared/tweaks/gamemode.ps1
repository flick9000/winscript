Write-Host '-- Disabling Game Mode' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\GameBar' -Name 'AutoGameModeEnabled' -Value 0
