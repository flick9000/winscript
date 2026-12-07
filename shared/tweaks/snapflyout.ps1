Write-Host '-- Disabling Snap Assist Flyout' -ForegroundColor Magenta
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "EnableSnapAssistFlyout" /t REG_DWORD /d 0 /f
