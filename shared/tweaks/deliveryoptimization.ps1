Write-Host '-- Disabling Delivery Optimization' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' -Name 'DODownloadMode' -Value 99
