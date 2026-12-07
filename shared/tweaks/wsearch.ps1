Write-Host '-- Disabling Windows Search' -ForegroundColor Magenta
Stop-Service -Name "wsearch"
Set-Service -Name "wsearch" -StartupType Disabled
Write-Host "Set service 'wsearch' startup type to disabled."