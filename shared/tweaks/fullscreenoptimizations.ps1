Write-Host '-- Disabling Fullscreen Optimizations' -ForegroundColor Magenta
reg add "HKCU\System\GameConfigStore" /v "GameDVR_DXGIHonorFSEWindowsCompatible" /t REG_DWORD /d 1 /f
