Write-Host '-- Disabling Delivery Optimization' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d "99" /f
