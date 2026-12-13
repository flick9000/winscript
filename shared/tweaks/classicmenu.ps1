Write-Host '-- Setting the Classic Right-Click Menu' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32' -Name '' -Value '' -Type REG_SZ
