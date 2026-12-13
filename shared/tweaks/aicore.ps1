Write-Host '-- Removing AI Core' -ForegroundColor Magenta
$aiPolicies = @(
    "DisableAIDataAnalysis",
    "DisableSettingsAgent",
    "DisableAgentConnectors",
    "DisableAgentWorkspaces",
    "DisableRemoteAgentConnectors"
)

foreach ($key in $aiPolicies) {
    Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name $key -Value 1
}

Set-TaskState -Name "\Microsoft\Windows\WindowsAI\" -Action Remove

$aiServices = @(
    "IsoEnvBroker",
    "IsolationSession",
    "IsoSessionCore",
    "WSAIFabricSvc"
)
Set-ServiceStartup $aiServices -Type Disabled -Stop

$aiPackages = @(
    'Microsoft.Windows.Ai.Copilot.Provider',
    'MicrosoftWindows.Client.CoPilot',
    'Microsoft.WindowsAiFoundation',
    'Microsoft.Windows.Recall',
    'MicrosoftWindows.Client.AIX',
    'Microsoft.WritingAssistant',
    'Microsoft.Office.ActionsServer',
    'aimgr',
    'WindowsWorkload.*',
    'MicrosoftCorporationII.WinML.Qualcomm*',
    'Microsoft.Edge.GameAssist'
)

$storeRoot = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore'

foreach ($package in $aiPackages) {
    $nonRemovable = @(Get-AppxPackage -Name $package -AllUsers -ErrorAction SilentlyContinue | Where-Object NonRemovable)
    foreach ($appx in $nonRemovable) {
        $sids = @($appx.PackageUserInformation.UserSecurityId | ForEach-Object { @($_.Sid, "$_") -ne '' | Select-Object -First 1 })
        foreach ($sid in ($sids + 'S-1-5-18' | Select-Object -Unique)) {
            New-Item -Path "$storeRoot\EndOfLife\$sid\$($appx.PackageFullName)" -Force | Out-Null
        }
        if ($appx.PackageFamilyName) {
            New-Item -Path "$storeRoot\Deprovisioned\$($appx.PackageFamilyName)" -Force | Out-Null
        }
    }
}

Remove-Packages -Packages $aiPackages -IncludeProvisioned
