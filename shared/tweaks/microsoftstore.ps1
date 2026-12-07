Write-Host '-- Uninstalling Microsoft Store' -ForegroundColor Magenta
if (-not (Get-AppxPackage "*Microsoft.WindowsStore*")) {
    Write-Host "Microsoft Store already uninstalled."
}
else {
    Get-AppxPackage "*Microsoft.WindowsStore*" | Remove-AppxPackage
    Write-Host "Uninstalled Microsoft Store."
}
