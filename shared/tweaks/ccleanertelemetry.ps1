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
    Set-RegValue -Path 'HKLM\SOFTWARE\Piriform\CCleaner' -Name "$path" -Value 0
}
