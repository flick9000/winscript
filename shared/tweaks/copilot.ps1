Write-Host '-- Removing Copilot' -ForegroundColor Magenta
Remove-Packages -Packages @("*Microsoft.CoPilot*", "*MicrosoftOfficeHub*") -IncludeProvisioned

Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'RemoveMicrosoftCopilotApp' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings' -Name 'AutoOpenCopilotLargeScreens' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'ShowCopilotButton' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\Shell\Copilot' -Name 'CopilotDisabledReason' -Value 'IsEnabledForGeographicRegionFailed' -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\WindowsCopilot' -Name 'AllowCopilotRuntime' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked' -Name '{CB3B0003-8088-4EDE-8769-8B354AB2FF8C}' -Value '' -Type REG_SZ
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\Shell\Copilot' -Name 'IsCopilotAvailable' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\Shell\Copilot\BingChat' -Name 'IsUserEligible' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\M365Copilot' -Name 'AutoStartDelayEnabled' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\M365Copilot' -Name 'IsCompanionWindowAvailable' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'TaskbarCompanion' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband\AuxilliaryPins' -Name 'CopilotPWAPin' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\Shell\BrandedKey' -Name 'BrandedKeyChoiceType' -Value "Search" -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\Shell\BrandedKey' -Name 'AppAumid' -Value "" -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Windows\CopilotKey' -Name 'SetCopilotHardwareKey' -Value "" -Type REG_SZ
Set-ServiceStartup "MicrosoftCopilotElevationService" -Type Manual -Stop

$edgePath = 'HKLM\SOFTWARE\Policies\Microsoft\Edge'
$edgeCopilot = @(
    "HubsSidebarEnabled",
    "CopilotPageAction",
    "CopilotPageContext",
    "Microsoft365CopilotChatIconEnabled",
    "EdgeEntraCopilotPageContext",
    "ComposeInlineEnabled",
    "NewTabPageBingChatEnabled",
    "TabServicesEnabled",
    "M365LinksAutoOpenCopilotEnabled",
    "CopilotNewTabPageEnabled",
    "CopilotAddressBarSuggestionsEnabled",
    "ShareBrowsingHistoryWithCopilotSearchAllowed",
    "CopilotCoworkToolActionsEnabled"
)

foreach ($key in $edgeCopilot) {
    Set-RegValue -Path $edgePath -Name $key -Value 0
}
