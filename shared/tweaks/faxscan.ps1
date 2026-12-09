Write-Host '-- Disabling Fax and Scan' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "FaxServicesClientPackage" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Host "Disabled the feature: 'FaxServicesClientPackage'."
} catch {
    Write-Host "Feature not found: 'FaxServicesClientPackage'."
}
