Write-Host '-- Removing AI AppX Packages' -ForegroundColor Magenta
$aiPackages = @(
    'Microsoft.Windows.Ai.Copilot.Provider',
    'Microsoft.Copilot',
    'Microsoft.WindowsAiFoundation',
    'Microsoft.Windows.Recall'
)

foreach ($package in $aiPackages) {
    try {
        $removed = $false
        $appxPackages = Get-AppxPackage -Name $package -AllUsers
        if ($appxPackages) {
            $appxPackages | Remove-AppxPackage -AllUsers -ErrorAction Stop
            $removed = $true
        }
        $provisionedPackages = Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq $package
        if ($provisionedPackages) {
            $provisionedPackages | Remove-AppxProvisionedPackage -Online -ErrorAction Stop | Out-Null
            $removed = $true
        }
        if ($removed) {
            Write-Host "Removed: $package"
        }
    }
    catch {
        Write-Host "Could not remove: $package" -ForegroundColor Red
    }
}