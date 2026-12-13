Write-Host '-- Disabling Handwriting Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization' -Name 'RestrictImplicitInkCollection' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization' -Name 'RestrictImplicitTextCollection' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports' -Name 'PreventHandwritingErrorReports' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\TabletPC' -Name 'PreventHandwritingDataSharing' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization' -Name 'AllowInputPersonalization' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\InputPersonalization\TrainedDataStore' -Name 'HarvestContacts' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Input\TIPC' -Name 'Enabled' -Value 0
