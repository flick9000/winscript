Write-Host '-- Disabling CCleaner Telemetry' -ForegroundColor Magenta
$ccleanerTelemetry = @(
    "Monitoring",
    "HelpImproveCCleaner",
    "SystemMonitoring",
    "UpdateAuto",
    "UpdateCheck",
    "CheckTrialOffer",
    "(Cfg)HealthCheck",
    "(Cfg)QuickClean",
    "(Cfg)QuickCleanIpm",
    "(Cfg)GetIpmForTrial",
    "(Cfg)SoftwareUpdater",
    "(Cfg)SoftwareUpdaterIpm"
)
foreach ($path in $ccleanerTelemetry) {
    reg add "HKLM\Software\Piriform\CCleaner" /v $path /t REG_DWORD /d 0 /f | Out-Null
    Write-Host "Disabled CCleaner telemetry: $path."
}
