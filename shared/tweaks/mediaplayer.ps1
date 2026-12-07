Write-Host '-- Disabling Windows Media Player' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "WindowsMediaPlayer" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Output "Disabled the feature: WindowsMediaPlayer."
}
catch {
    Write-Output "Feature not found: WindowsMediaPlayer." 
}
