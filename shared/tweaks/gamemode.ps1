Write-Host '-- Disabling Game Mode' -ForegroundColor Magenta
reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v "AutoGameModeEnabled" /t REG_DWORD /d 0 /f
