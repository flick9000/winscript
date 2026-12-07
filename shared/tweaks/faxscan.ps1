Write-Host '-- Disabling Fax and Scan' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "FaxServicesClientPackage" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Output "Successfully disabled the feature FaxServicesClientPackage"
}
catch {
    Write-Output "Feature not found: FaxServicesClientPackage" 
}
