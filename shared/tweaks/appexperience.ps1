Write-Host '-- Disabling Application Experience Telemetry' -ForegroundColor Magenta
$experienceTelemetry = @(
    "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser",
    "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp",
    "\Microsoft\Windows\Application Experience\StartupAppTask",
    "\Microsoft\Windows\Application Experience\PcaPatchDbTask",
    "\Microsoft\Windows\Application Experience\MareBackup"
)
foreach ($task in $experienceTelemetry) {
    Disable-ScheduledTask -TaskName $task
}