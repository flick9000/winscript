Write-Host '-- Adding End Task to the Right-Click Menu' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v "TaskbarEndTask" /t REG_DWORD /d 1 /f
