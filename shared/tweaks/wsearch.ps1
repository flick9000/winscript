Write-Host '-- Disabling Windows Search' -ForegroundColor Magenta
Stop-Service -Name "wsearch"
Set-Service -Name "wsearch" -StartupType Disabled
