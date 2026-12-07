Write-Host '-- Disabling Adobe Updates' -ForegroundColor Magenta
Disable-ScheduledTask -TaskName "\Adobe Acrobat Update Task"
Set-Service -Name "AdobeARMservice" -StartupType Disabled
Set-Service -Name "adobeupdateservice" -StartupType Disabled
