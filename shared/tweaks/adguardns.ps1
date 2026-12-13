Write-Host '-- Setting AdGuard DNS' -ForegroundColor Magenta
Set-AdapterDns -Name "AdGuard" -Primary "94.140.14.14" -Secondary "94.140.15.15"
