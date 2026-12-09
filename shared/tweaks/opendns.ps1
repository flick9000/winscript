Write-Host '-- Setting OpenDNS DNS' -ForegroundColor Magenta
Set-AdapterDns -Name "OpenDNS" -Primary "208.67.222.222" -Secondary "208.67.220.220"
