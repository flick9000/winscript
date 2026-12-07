Write-Host '-- Disabling PowerShell Telemetry' -ForegroundColor Magenta
setx POWERSHELL_TELEMETRY_OPTOUT 1 | Out-Null
Write-Host "Disabled PowerShell telemetry."
