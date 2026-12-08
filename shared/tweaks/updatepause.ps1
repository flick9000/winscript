Write-Host '-- Extending the Windows Update Pause Limit to 20 Years' -ForegroundColor Magenta
Write-Host "NOTE: This does not disable updates by itself; the user must pause updates in Windows Settings."
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings' -Name 'FlightSettingsMaxPauseDays' -Value 7300
