Write-Host '-- Setting Google DNS' -ForegroundColor Magenta
Set-AdapterDns -Name "Google" -Primary "8.8.8.8" -Secondary "8.8.4.4"
