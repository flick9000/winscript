Write-Host '-- Removing Recall' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Recall" -Online -NoRestart -ErrorAction Stop | Out-Null
    Write-Host "Removed the Recall feature."
} catch {
    Write-Host "Feature not found: Recall."
}
$recallTasks = @('\Microsoft\Windows\WindowsAI\*', '\Microsoft\Windows\Recall\*')
foreach ($taskPath in $recallTasks) {
    try {
        $tasks = Get-ScheduledTask -TaskPath $taskPath
        if ($tasks) {
            $tasks | Unregister-ScheduledTask -Confirm:$false -ErrorAction Stop
            $taskCount = ($tasks | Measure-Object).Count
            Write-Host "Removed $taskCount task(s) from: $taskPath." -ForegroundColor Magenta
        }
    } catch {
        Write-Host "Could not remove tasks from: $taskPath."
    }
}
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'DisableAIDataAnalysis' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'AllowRecallEnablement' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI' -Name 'TurnOffSavingSnapshots' -Value 1
