Write-Host '-- Disabling BitLocker Drive Encryption' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\BitLocker" /v "PreventDeviceEncryption" /t REG_DWORD /d 1 /f
