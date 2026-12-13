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
Remove-Packages -Packages $xboxPackages

$xboxServices = @("XblAuthManager", "XblGameSave", "XboxGipSvc", "XboxNetApiSvc")
Set-ServiceStartup -Name $xboxServices -Type Manual
