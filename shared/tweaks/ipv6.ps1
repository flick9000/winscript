Write-Host '-- Setting IPv4 Priority' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters' -Name 'DisabledComponents' -Value 32
