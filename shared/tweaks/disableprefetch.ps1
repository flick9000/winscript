Write-Host '-- Disabling Prefetch' -ForegroundColor Magenta
Stop-Service -Name "sysmain" -Force
Set-Service -Name "sysmain" -StartupType Disabled
Write-Host "Set service 'sysmain' startup type to disabled."
