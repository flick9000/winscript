Write-Host '-- Disabling Diagnostics Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\appDiagnostics' -Name 'Value' -Value 'Deny' -Type REG_SZ
