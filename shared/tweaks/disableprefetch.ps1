Write-Host '-- Disabling Prefetch' -ForegroundColor Magenta
Set-ServiceStartup -Name 'sysmain' -Type Disabled -Stop
