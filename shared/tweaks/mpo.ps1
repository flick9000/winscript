Write-Host '-- Disabling Multiplane Overlay (MPO)' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\Dwm' -Name 'OverlayTestMode' -Value 5
