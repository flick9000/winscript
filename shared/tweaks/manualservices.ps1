Write-Host '-- Setting Non-Essential Services to Manual' -ForegroundColor Magenta
$manualServices = @(
    "CDPSvc",
    "InventorySvc",
    "MicrosoftEdgeElevationService",
    "MsKeyboardFilter",
    "PcaSvc",
    "StorSvc",
    "UsoSvc",
    "WpnService",
    "camsvc",
    "cbdhsvc",
    "edgeupdate",
    "vmvss",
    "BITS",
    "BthAvctpSvc",
    "DoSvc",
    "DusmSvc",
    "icssvc",
    "lfsvc",
    "MapsBroker",
    "PhoneSvc",
    "SharedAccess",
    "TrkWks",
    "WdiServiceHost",
    "WdiSystemHost",
    "WerSvc",
    "wisvc"
)
$disabledServices = @(
    "AppVClient",
    "AssignedAccessManagerSvc",
    "DiagTrack",
    "dmwappushservice",
    "RetailDemo",
    "RemoteRegistry",
    "SEMgrSvc",
    "WMPNetworkSvc",
    "WpcMonSvc",
    "WalletService",
    "SmsRouter",
    "NaturalAuthentication",
    "HvHost",
    "vmicguestinterface",
    "vmicheartbeat",
    "vmickvpexchange",
    "vmicrdv",
    "vmicshutdown",
    "vmictimesync",
    "vmicvmsession"
)

Set-ServiceStartup -Name $manualServices -Type Manual
Set-ServiceStartup -Name $disabledServices -Type Disabled
