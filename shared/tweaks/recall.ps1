Write-Host '-- Removing Recall' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Recall" -Remove -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Host "Disabled the feature: 'Recall'."
} catch {
    Write-Host "Feature not found: Recall."
}

Set-TaskState -Name "\Microsoft\Windows\Recall\" -Action Remove

Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'AllowRecallEnablement' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'TurnOffSavingSnapshots' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband\AuxilliaryPins' -Name 'RecallPin' -Value 0
