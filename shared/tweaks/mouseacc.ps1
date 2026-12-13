Write-Host '-- Disabling Mouse Acceleration' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Control Panel\Mouse' -Name 'MouseSpeed' -Value 0 -Type REG_SZ
Set-RegValue -Path 'HKCU\Control Panel\Mouse' -Name 'MouseThreshold1' -Value 0 -Type REG_SZ
Set-RegValue -Path 'HKCU\Control Panel\Mouse' -Name 'MouseThreshold2' -Value 0 -Type REG_SZ
