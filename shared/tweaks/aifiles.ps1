Write-Host '-- Removing AI Files' -ForegroundColor Magenta
$aiPaths = @(
    "$env:ProgramFiles\WindowsApps\Microsoft.Copilot*",
    "$env:ProgramFiles\WindowsApps\Microsoft.Windows.Ai*",
    "$env:LocalAppData\Packages\Microsoft.Copilot*",
    "$env:LocalAppData\Packages\Microsoft.Windows.Ai*",
    "$env:SystemRoot\SystemApps\Microsoft.Windows.Copilot*"
)
foreach ($path in $aiPaths) {
    if (Test-Path $path) {
        try {
            Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
            Write-Host "Removed: $path" -ForegroundColor Magenta
        }
        catch {
            Write-Host "Could not remove: $path" -ForegroundColor Red
        }
    }
}
