Write-Host '-- Uninstalling Microsoft Store' -ForegroundColor Magenta
Get-AppxPackage "*Microsoft.WindowsStore*" | Remove-AppxPackage
