Write-Host '-- Disabling Microsoft Store Background Apps' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v "GlobalUserDisabled" /t REG_DWORD /d "1" /f
