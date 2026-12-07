Write-Host '-- Disabling Google updates' -ForegroundColor Magenta
Set-Service -Name "gupdate" -StartupType Disabled
Set-Service -Name "gupdatem" -StartupType Disabled
