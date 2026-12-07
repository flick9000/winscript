Write-Host '-- Disabling Internet Access to Windows DRM' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\WMDRM" /v "DisableOnline" /t REG_DWORD /d 1 /f
