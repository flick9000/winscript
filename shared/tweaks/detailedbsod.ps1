Write-Host '-- Enabling Detailed BSOD' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\System\CurrentControlSet\Control\CrashControl' -Name 'DisplayParameters' -Value 1
