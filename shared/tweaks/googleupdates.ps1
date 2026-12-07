Write-Host '-- Disabling Google Updates' -ForegroundColor Magenta
Set-Service -Name "gupdate" -StartupType Disabled
Set-Service -Name "gupdatem" -StartupType Disabled
