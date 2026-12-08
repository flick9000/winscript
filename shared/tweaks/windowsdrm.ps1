Write-Host '-- Disabling Internet Access to Windows DRM' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\WMDRM' -Name 'DisableOnline' -Value 1
