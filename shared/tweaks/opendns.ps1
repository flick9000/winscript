Write-Host '-- Setting OpenDNS DNS' -ForegroundColor Magenta
$adapterName = (Get-NetAdapter | Where-Object { $_.Status -eq "Up" }).Name
Set-DnsClientServerAddress -InterfaceAlias $adapterName -ServerAddresses @("208.67.222.222", "208.67.220.220")
