Write-Host '-- Disabling Sticky Keys' -ForegroundColor Magenta
reg add "HKCU\Control Panel\Accessibility\StickyKeys" /v "Flags" /t REG_SZ /d "58" /f
