Write-Host '-- Disabling Automatic Map Downloads' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Maps' -Name 'AllowUntriggeredNetworkTrafficOnSettingsPage' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\Maps' -Name 'AutoDownloadAndUpdateMapData' -Value 0
