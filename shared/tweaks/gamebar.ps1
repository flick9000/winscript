Write-Host '-- Disabling Game Bar' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR' -Name 'AllowGameDVR' -Value 0
Set-RegValue -Path 'HKCU\System\GameConfigStore' -Name 'GameDVR_Enabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR' -Name 'AppCaptureEnabled' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\GameBar' -Name 'UseNexusForGameBarEnabled' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\GameBar' -Name 'ShowStartupPanel' -Value 0
