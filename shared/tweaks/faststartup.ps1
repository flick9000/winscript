Write-Host '-- Disabling Fast Startup' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v "HiberbootEnabled" /t REG_DWORD /d 0 /f
