Write-Host '-- Disabling Adobe Updates' -ForegroundColor Magenta
Set-TaskState "Adobe Acrobat Update Task" -Action Disable
Set-ServiceStartup -Name 'AdobeARMservice', 'adobeupdateservice' -Type Disabled
