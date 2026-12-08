Write-Host '-- Disabling Trusted Devices Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\DeviceAccess\Global\{C1D23ACC-752B-43E5-8448-8D0E519CD6D6}' -Name 'Value' -Value 'Deny' -Type REG_SZ
