Write-Host '-- Disabling Windows Feedback Experience Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Siuf\Rules' -Name 'NumberOfSIUFInPeriod' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection' -Name 'DoNotShowFeedbackNotifications' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' -Name 'DoNotShowFeedbackNotifications' -Value 1
