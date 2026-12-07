Write-Host '-- Disabling Notification Tray' -ForegroundColor Magenta
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v "DisableNotificationCenter" /d "1" /t REG_DWORD /f
