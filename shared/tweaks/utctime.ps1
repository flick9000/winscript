Write-Host '-- Setting Hardware Clock to UTC' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\TimeZoneInformation" /v RealTimeIsUniversal /t REG_DWORD /d 1 /f
