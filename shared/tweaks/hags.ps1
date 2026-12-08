Write-Host '-- Disabling HAGS' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode' -Value 1
