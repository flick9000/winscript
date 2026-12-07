Write-Host '-- Disabling Multiplane Overlay (MPO)' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayTestMode" /t REG_DWORD /d "00000005" /f
