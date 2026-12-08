Write-Host '-- Showing Hidden Files' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d 1 /f
