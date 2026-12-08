Write-Host '-- Disabling Num Lock on Startup' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Control Panel\Keyboard' -Name 'InitialKeyboardIndicators' -Value 0 -Type REG_SZ
