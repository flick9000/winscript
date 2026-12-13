Write-Host '-- Debloating Edge' -ForegroundColor Magenta
$edgePath = 'HKLM\SOFTWARE\Policies\Microsoft\Edge'
$edgePolicies = @(
    "PersonalizationReportingEnabled",
    "ShowRecommendationsEnabled",
    "UserFeedbackAllowed",
    "AlternateErrorPagesEnabled",
    "EdgeShoppingAssistantEnabled",
    "MicrosoftEdgeInsiderPromotionEnabled",
    "RelatedMatchesCloudServiceEnabled",
    "ShowMicrosoftRewards",
    "MetricsReportingEnabled",
    "StartupBoostEnabled",
    "SpotlightExperiencesAndRecommendationsEnabled",
    "DiagnosticData",
    "EdgeAssetDeliveryServiceEnabled",
    "CryptoWalletEnabled",
    "EdgeHistoryAISearchEnabled",
    "NewTabPageContentEnabled",
    "DefaultBrowserSettingEnabled",
    "ShowAcrobatSubscriptionButton",
    "DefaultBrowserSettingsCampaignEnabled",
    "BuiltInAIAPIsEnabled",
    "AIGenThemesEnabled",
    "RemixAvailability",
    "BlueprintGWAAvailability",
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

foreach ($policy in $edgePolicies) {
    Set-RegValue -Path $edgePath -Name $policy -Value 0
}

Set-RegValue -Path $edgePath -Name 'HideFirstRunExperience' -Value 1
Set-RegValue -Path $edgePath -Name 'ConfigureDoNotTrack' -Value 1
Set-RegValue -Path $edgePath -Name 'NewTabPageHideDefaultTopSites' -Value 1
