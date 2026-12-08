Write-Host '-- Limiting Windows Defender Usage' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan' -Name 'AvgCPULoadFactor' -Value 25
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Scan' -Name 'ScanAvgCPULoadFactor' -Value 25
