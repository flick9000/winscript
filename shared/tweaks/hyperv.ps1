Write-Host '-- Disabling Hyper-V' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Microsoft-Hyper-V-All" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Output "Successfully disabled the feature Microsoft-Hyper-V-All."
}
catch {
    Write-Output "Feature not found: Microsoft-Hyper-V-All" 
}
