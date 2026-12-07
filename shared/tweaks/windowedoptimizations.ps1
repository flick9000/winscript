Write-Host '-- Disabling Optimizations for Windowed Games' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\DirectX\UserGpuPreferences" /v "DirectXUserGlobalSettings" /t REG_SZ /d "SwapEffectUpgradeEnable=0;" /f
