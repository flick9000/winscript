Write-Host '-- Disabling Storage Sense' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\StorageSense\Parameters\StoragePolicy" /v "01" /t REG_DWORD /d 0 /f
