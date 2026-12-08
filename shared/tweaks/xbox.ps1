Write-Host '-- Uninstalling Xbox' -ForegroundColor Magenta
$xboxPackages = @(
    "Microsoft.XboxApp",
    "Microsoft.Xbox.TCUI",
    "Microsoft.XboxGamingOverlay",
    "Microsoft.XboxGameOverlay",
    "Microsoft.XboxIdentityProvider",
    "Microsoft.XboxSpeechToTextOverlay",
    "Microsoft.GamingApp"
)
foreach ($package in $xboxPackages) {
    $package = Get-AppxPackage $package -AllUsers
    if ($package) {
        $package | Remove-AppxPackage -AllUsers
        Write-Host "Removed: $($package.Name)."
    }
}
$xboxServices = @("XblAuthManager", "XblGameSave", "XboxGipSvc", "XboxNetApiSvc")
foreach ($service in $xboxServices) {
    Set-Service -Name $service -StartupType Manual
    Write-Host "Set service '$service' startup type to manual."
}
