Write-Host '-- Debloating Brave' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveRewardsDisabled' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveWalletDisabled' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveAIChatEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveStatsPingEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveNewsDisabled' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveTalkDisabled' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BravePlaylistEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveSpeedreaderEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveWaybackMachineEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'TorDisabled' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'IPFSEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveP3AEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'BraveWebDiscoveryEnabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'GenAILocalFoundationalModelSettings' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\BraveSoftware\Brave' -Name 'DevToolsGenAiSettings' -Value 1
