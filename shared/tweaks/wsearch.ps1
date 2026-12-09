Write-Host '-- Disabling Windows Search' -ForegroundColor Magenta
Set-ServiceStartup -Name 'wsearch' -Type Disabled -Stop
