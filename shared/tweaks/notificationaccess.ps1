Write-Host '-- Disabling Notification Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\userNotificationListener' -Name 'Value' -Value 'Deny' -Type REG_SZ
