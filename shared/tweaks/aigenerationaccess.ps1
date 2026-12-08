Write-Host '-- Disabling AI Generation Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\systemAIModels' -Name 'Value' -Value 'Deny' -Type REG_SZ
