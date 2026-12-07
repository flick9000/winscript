Write-Host '-- Disabling the Windows Platform Binary Table' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager" /v "DisableWpbtExecution" /t REG_DWORD /d 1 /f
