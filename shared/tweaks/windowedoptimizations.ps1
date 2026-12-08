Write-Host '-- Disabling Optimizations for Windowed Games' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\DirectX\UserGpuPreferences' -Name 'DirectXUserGlobalSettings' -Value 'SwapEffectUpgradeEnable=0;' -Type REG_SZ
