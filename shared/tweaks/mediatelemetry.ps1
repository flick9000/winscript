Write-Host '-- Disabling Media Player Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\MediaPlayer\Preferences' -Name 'UsageTracking' -Value 0
