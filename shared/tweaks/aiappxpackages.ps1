Write-Host '-- Removing AI AppX Packages' -ForegroundColor Magenta
$aiPackages = @(
    'Microsoft.Windows.Ai.Copilot.Provider',
    'Microsoft.Copilot',
    'Microsoft.WindowsAiFoundation',
    'Microsoft.Windows.Recall',
    'MicrosoftWindows.Client.AIX',
    'Microsoft.WritingAssistant',
    'Microsoft.Office.ActionsServer',
    'WindowsWorkload.*',
    'Microsoft.Edge.GameAssist',
    'Microsoft.MicrosoftOfficeHub'
)
Remove-Packages -Packages $aiPackages -IncludeProvisioned
