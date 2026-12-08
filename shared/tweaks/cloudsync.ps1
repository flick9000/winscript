Write-Host '-- Disabling Cloud Sync' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync' -Name 'DisableSettingSync' -Value 2
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\SettingSync' -Name 'DisableSettingSyncUserOverride' -Value 1
