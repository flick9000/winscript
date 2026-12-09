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
Set-ServiceStartup -Name $xboxServices -Type Manual
