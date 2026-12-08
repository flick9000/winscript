Write-Host '-- Uninstalling Microsoft Store' -ForegroundColor Magenta
if (-not (Get-AppxPackage "*Microsoft.WindowsStore*")) {
    Write-Host "Microsoft Store is already uninstalled."
} else {
    Get-AppxPackage "*Microsoft.WindowsStore*" -AllUsers | Remove-AppxPackage -AllUsers
    Write-Host "Uninstalled Microsoft Store."
}
