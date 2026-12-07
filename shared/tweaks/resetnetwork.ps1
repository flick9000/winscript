Write-Host '-- Resetting Network' -ForegroundColor Magenta
ipconfig /flushdns | Out-Null
Write-Host "Flushed the DNS Resolver Cache."
ipconfig /release | Out-Null
Write-Host "Released the current IP address."
ipconfig /renew | Out-Null
Write-Host "Renewed the IP address from the DHCP server."
netsh winsock reset | Out-Null
Write-Host "Resetted the Winsock Catalog."
netsh int ip reset | Out-Null
Write-Host "Resetted the TCP/IP stack."