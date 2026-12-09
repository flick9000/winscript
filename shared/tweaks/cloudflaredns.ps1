Write-Host '-- Setting Cloudflare DNS' -ForegroundColor Magenta
Set-AdapterDns -Name "Cloudflare" -Primary "1.1.1.1" -Secondary "1.0.0.1"
