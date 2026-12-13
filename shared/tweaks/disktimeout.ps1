Write-Host '-- Disabling Disk Idle Timeout' -ForegroundColor Magenta
powercfg /SETACVALUEINDEX SCHEME_CURRENT 0012ee47-9041-4b5d-9b77-535fba8b1442 6738e2c4-e8a5-4a42-b16a-e040e769756e 0
Write-Host "Disabled Disk Idle Timeout."
