Write-Host '-- Disabling Media Player Telemetry' -ForegroundColor Magenta
reg add "HKCU\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d 0 /f
