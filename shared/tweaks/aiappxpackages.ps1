Write-Host '-- Removing AI AppX Packages' -ForegroundColor Magenta
$aiPackages = @(
    'Microsoft.Windows.Ai.Copilot.Provider',
    'Microsoft.Copilot',
    'Microsoft.WindowsAiFoundation',
    'Microsoft.Windows.Recall'
)
Remove-Packages -Packages $aiPackages -IncludeProvisioned
