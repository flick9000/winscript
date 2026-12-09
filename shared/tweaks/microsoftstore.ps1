Write-Host '-- Uninstalling Microsoft Store' -ForegroundColor Magenta
Remove-Packages -Packages "*Microsoft.WindowsStore*"
