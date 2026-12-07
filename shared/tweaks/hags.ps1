Write-Host '-- Disabling HAGS' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 1 /f
