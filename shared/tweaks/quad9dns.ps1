Write-Host '-- Setting Quad9 DNS' -ForegroundColor Magenta
Set-AdapterDns -Name "Quad9" -Primary "9.9.9.9" -Secondary "149.112.112.112"
