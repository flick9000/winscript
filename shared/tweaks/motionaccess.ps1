Write-Host '-- Disabling Motion Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\activity' -Name 'Value' -Value 'Deny' -Type REG_SZ
