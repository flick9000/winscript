Write-Host '-- Removing Mouse Hover and Menu Delays' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Control Panel\Desktop' -Name 'MenuShowDelay' -Value 0 -Type REG_SZ
Set-RegValue -Path 'HKCU\Control Panel\Mouse' -Name 'MouseHoverTime' -Value 0 -Type REG_SZ
