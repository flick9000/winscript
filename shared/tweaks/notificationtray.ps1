Write-Host '-- Disabling Notification Tray' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Windows\Explorer' -Name 'DisableNotificationCenter' -Value 1
