Write-Host '-- Disabling Hyper-V' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Microsoft-Hyper-V-All" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Host "Disabled the feature: 'Microsoft-Hyper-V-All'."
} catch {
    Write-Host "Feature not found: 'Microsoft-Hyper-V-All'."
}
