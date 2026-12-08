Write-Host '-- Disabling Sticky Keys' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Control Panel\Accessibility\StickyKeys' -Name 'Flags' -Value 506 -Type REG_SZ
