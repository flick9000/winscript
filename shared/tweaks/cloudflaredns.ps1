Write-Host '-- Setting Cloudflare DNS' -ForegroundColor Magenta
$adapterName = (Get-NetAdapter | Where-Object { $_.Status -eq "Up" }).Name
Set-DnsClientServerAddress -InterfaceAlias $adapterName -ServerAddresses @("1.1.1.1", "1.0.0.1")
