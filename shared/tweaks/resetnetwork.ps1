Write-Host '-- Resetting Network' -ForegroundColor Magenta
ipconfig /flushdns
ipconfig /release | Out-Null
ipconfig /renew | Out-Null
netsh winsock reset | Out-Null
netsh int ip reset | Out-Null
