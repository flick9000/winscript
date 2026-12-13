Write-Host '-- Setting Hardware Clock to UTC' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Control\TimeZoneInformation' -Name 'RealTimeIsUniversal' -Value 1
