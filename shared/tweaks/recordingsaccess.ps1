Write-Host '-- Disabling Recordings Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\graphicsCaptureProgrammatic' -Name 'Value' -Value 'Deny' -Type REG_SZ
