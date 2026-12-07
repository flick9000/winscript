Write-Host '-- Hiding Recently Added Apps in Start Menu' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Start" /v "ShowRecentList" /t REG_DWORD /d "0" /f
