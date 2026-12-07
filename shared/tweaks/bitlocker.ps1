Write-Host '-- Disabling Bitlocker Drive Encryption' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\BitLocker" /v "PreventDeviceEncryption" /t REG_DWORD /d 1 /f
Disable-BitLocker -MountPoint $Env:SystemDrive -ErrorAction SilentlyContinue
