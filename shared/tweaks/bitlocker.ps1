Write-Host '-- Disabling BitLocker Drive Encryption' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Control\BitLocker' -Name 'PreventDeviceEncryption' -Value 1
