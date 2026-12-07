Write-Host '-- Disabling Num Lock on Startup' -ForegroundColor Magenta
reg add "HKCU\Control Panel\Keyboard" /v "InitialKeyboardIndicators" /t REG_SZ /d "0" /f
