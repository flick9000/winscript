Write-Host '-- Disabling Visual Studio Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Wow6432Node\Microsoft\VSCommon\14.0\SQM' -Name 'OptIn' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM' -Name 'OptIn' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Wow6432Node\Microsoft\VSCommon\16.0\SQM' -Name 'OptIn' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Wow6432Node\Microsoft\VSCommon\17.0\SQM' -Name 'OptIn' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\VisualStudio\SQM' -Name 'OptIn' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\VisualStudio\Telemetry' -Name 'TurnOffSwitch' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback' -Name 'DisableFeedbackDialog' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback' -Name 'DisableEmailInput' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\VisualStudio\Feedback' -Name 'DisableScreenshotCapture' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\VisualStudio\IntelliCode' -Name 'DisableRemoteAnalysis' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\VSCommon\16.0\IntelliCode' -Name 'DisableRemoteAnalysis' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\VSCommon\17.0\IntelliCode' -Name 'DisableRemoteAnalysis' -Value 1

Remove-ItemProperty -Path "HKLM:\Software\Microsoft\VisualStudio\DiagnosticsHub" -Name "LogLevel" -Force
