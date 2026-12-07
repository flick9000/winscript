Write-Host '-- Uninstalling Widgets' -ForegroundColor Magenta
if (-not (Get-AppxPackage "*WebExperience*")) {
    Write-Host "WebExperience already uninstalled."
}
else {
    Get-AppxPackage "*WebExperience*" -AllUsers | Remove-AppxPackage -AllUsers
    Write-Host "Uninstalled WebExperience."
}
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.Client.WebExperience_cw5n1h2txyewy" /f
