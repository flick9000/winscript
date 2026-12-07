Write-Host '-- Disabling Click To Do' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableClickToDo" /t REG_DWORD /d 1 /f
