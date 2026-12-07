Write-Host '-- Enabling Detailed BSOD' -ForegroundColor Magenta
reg add "HKLM\System\CurrentControlSet\Control\CrashControl" /v "DisplayParameters" /t REG_DWORD /d 1 /f
