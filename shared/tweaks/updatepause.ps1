Write-Host '-- Extending the Windows Update Pause Limit to 20 Years' -ForegroundColor Magenta
Write-Host "NOTE: This does not disable updates by itself; the user must pause updates in Windows Settings."
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "FlightSettingsMaxPauseDays" /t REG_DWORD /d 7300 /f
