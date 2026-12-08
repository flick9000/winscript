Write-Host '-- Disabling Office Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\15.0\Outlook\Options\Mail' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Mail' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\15.0\Outlook\Options\Calendar' -Name 'EnableCalendarLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Calendar' -Name 'EnableCalendarLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\15.0\Word\Options' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Word\Options' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Office\15.0\OSM' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Office\16.0\OSM' -Name 'EnableLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Office\15.0\OSM' -Name 'EnableUpload' -Value 0
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Office\16.0\OSM' -Name 'EnableUpload' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\Common\ClientTelemetry' -Name 'DisableTelemetry' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Common\ClientTelemetry' -Name 'DisableTelemetry' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\Common\ClientTelemetry' -Name 'VerboseLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Common\ClientTelemetry' -Name 'VerboseLogging' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\15.0\Common' -Name 'QMEnable' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Common' -Name 'QMEnable' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\15.0\Common\Feedback' -Name 'Enabled' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Office\16.0\Common\Feedback' -Name 'Enabled' -Value 0
$officeTasks = @(
    "\Microsoft\Office\OfficeTelemetryAgentFallBack",
    "\Microsoft\Office\OfficeTelemetryAgentLogOn",
    "\Microsoft\Office\OfficeTelemetryAgentFallBack2016",
    "\Microsoft\Office\OfficeTelemetryAgentLogOn2016",
    "\Microsoft\Office\Office 15 Subscription Heartbeat",
    "\Microsoft\Office\Office 16 Subscription Heartbeat"
)
foreach ($task in $officeTasks) {
    $result = Disable-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue
    if ($result -and $result.State -eq 'Disabled') {
        Write-Host "Disabled: $task."
    }
}
