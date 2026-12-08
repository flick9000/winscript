Write-Host '-- Setting AdGuard DNS' -ForegroundColor Magenta
$adapterName = (Get-NetAdapter | Where-Object { $_.Status -eq "Up" }).Name
Set-DnsClientServerAddress -InterfaceAlias $adapterName -ServerAddresses @("94.140.14.14", "94.140.15.15")
