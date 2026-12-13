Write-Host '-- Disabling PowerShell Telemetry' -ForegroundColor Magenta
[Environment]::SetEnvironmentVariable("POWERSHELL_TELEMETRY_OPTOUT", "1", "Machine")
Write-Host "Set 'POWERSHELL_TELEMETRY_OPTOUT' to 1."
