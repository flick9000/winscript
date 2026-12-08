Write-Host '-- Removing Copilot' -ForegroundColor Magenta
if (-not (Get-AppxPackage "*Microsoft.CoPilot*")) {
    Write-Host "Microsoft Copilot is already uninstalled."
} else {
    Get-AppxPackage "*Microsoft.CoPilot*" -AllUsers | Remove-AppxPackage -AllUsers
    Write-Host "Uninstalled Microsoft Copilot."
}
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
Set-RegValue -Path 'HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot' -Name 'TurnOffWindowsCopilot' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings' -Name 'AutoOpenCopilotLargeScreens' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'ShowCopilotButton' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\Shell\Copilot' -Name 'CopilotDisabledReason' -Value 'IsEnabledForGeographicRegionFailed' -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\WindowsCopilot' -Name 'AllowCopilotRuntime' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked' -Name '{CB3B0003-8088-4EDE-8769-8B354AB2FF8C}' -Value '' -Type REG_SZ
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\Shell\Copilot' -Name 'IsCopilotAvailable' -Value 0
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\Shell\Copilot\BingChat' -Name 'IsUserEligible' -Value 0
