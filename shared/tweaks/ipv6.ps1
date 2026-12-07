Write-Host '-- Setting IPv4 Priority' -ForegroundColor Magenta
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v "DisabledComponents" /t REG_DWORD /d 32 /f
