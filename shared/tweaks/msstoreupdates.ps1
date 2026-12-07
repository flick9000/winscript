Write-Host '-- Disabling Microsoft Store App Updates' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\WindowsStore" /v "AutoDownload" /t REG_DWORD /d 2 /f
