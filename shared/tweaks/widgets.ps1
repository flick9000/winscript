Write-Host '-- Uninstalling Widgets' -ForegroundColor Magenta
if (-not (Get-AppxPackage "*WebExperience*")) {
    Write-Host "The Widgets package is already uninstalled."
} else {
    Get-AppxPackage "*WebExperience*" -AllUsers | Remove-AppxPackage -AllUsers
    Write-Host "Uninstalled the Widgets package."
}
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.Client.WebExperience_cw5n1h2txyewy' -Name '' -Value '' -Type REG_SZ
