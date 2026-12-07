Write-Host '-- Extend Windows Update Pause Limit to 20 years' -ForegroundColor Magenta
Write-Host "-- NOTE: This does not disable updates by itself, user needs to pause updates in Windows Settings." -ForegroundColor Yellow
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "FlightSettingsMaxPauseDays" /t REG_DWORD /d 7300 /f
