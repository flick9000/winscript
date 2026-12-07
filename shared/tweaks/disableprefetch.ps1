Write-Host '-- Disabling Prefetch' -ForegroundColor Magenta
Stop-Service -Name "sysmain"
Set-Service -Name "sysmain" -StartupType Disabled
