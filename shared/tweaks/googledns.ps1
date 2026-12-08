Write-Host '-- Setting Google DNS' -ForegroundColor Magenta
$adapterName = (Get-NetAdapter | Where-Object { $_.Status -eq "Up" }).Name
Set-DnsClientServerAddress -InterfaceAlias $adapterName -ServerAddresses @("8.8.8.8", "8.8.4.4")
