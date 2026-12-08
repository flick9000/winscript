Write-Host '-- Disabling Fullscreen Optimizations' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\System\GameConfigStore' -Name 'GameDVR_DXGIHonorFSEWindowsCompatible' -Value 1
