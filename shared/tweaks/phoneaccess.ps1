Write-Host '-- Disabling Phone Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy' -Name 'LetAppsAccessPhone' -Value 2
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy' -Name 'LetAppsAccessPhone_UserInControlOfTheseApps' -Type REG_MULTI_SZ
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy' -Name 'LetAppsAccessPhone_ForceAllowTheseApps' -Type REG_MULTI_SZ
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy' -Name 'LetAppsAccessPhone_ForceDenyTheseApps' -Type REG_MULTI_SZ
