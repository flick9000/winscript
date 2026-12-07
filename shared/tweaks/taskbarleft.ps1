Write-Host '-- Moving Taskbar Icons to the Left' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 /f
