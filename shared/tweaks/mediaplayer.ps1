Write-Host '-- Disabling Windows Media Player' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "WindowsMediaPlayer" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Host "Disabled the feature: 'WindowsMediaPlayer'."
} catch {
    Write-Host "Feature not found: 'WindowsMediaPlayer'."
}
