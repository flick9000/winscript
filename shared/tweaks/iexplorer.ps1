Write-Host '-- Disabling Internet Explorer' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Internet-Explorer-Optional-amd64" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Output "Successfully disabled the feature Internet-Explorer-Optional-amd64."
}
catch {
    Write-Output "Feature not found: Internet-Explorer-Optional-amd64" 
}
