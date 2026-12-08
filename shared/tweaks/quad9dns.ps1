Write-Host '-- Setting Quad9 DNS' -ForegroundColor Magenta
$adapterName = (Get-NetAdapter | Where-Object { $_.Status -eq "Up" }).Name
Set-DnsClientServerAddress -InterfaceAlias $adapterName -ServerAddresses @("9.9.9.9", "149.112.112.112")
