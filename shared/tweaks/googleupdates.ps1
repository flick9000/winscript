Write-Host '-- Disabling Google Updates' -ForegroundColor Magenta
Set-ServiceStartup -Name 'gupdate', 'gupdatem' -Type Disabled
