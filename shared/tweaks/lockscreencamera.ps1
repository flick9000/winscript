Write-Host '-- Disabling Lock Screen Camera' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Personalization" /v "NoLockScreenCamera" /t REG_DWORD /d 1 /f
