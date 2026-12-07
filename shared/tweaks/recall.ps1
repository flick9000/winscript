Write-Host '-- Disabling Recall' -ForegroundColor Magenta
try {
    Disable-WindowsOptionalFeature -FeatureName "Recall" -Online -NoRestart -ErrorAction Stop
    Write-Output "Successfully disabled the feature Recall."
}
catch {
    Write-Output "Feature not found." 
}
$recallTasks = @('\Microsoft\Windows\WindowsAI\*', '\Microsoft\Windows\Recall\*')
foreach ($taskPath in $recallTasks) {
    try {
        $tasks = Get-ScheduledTask -TaskPath $taskPath
        if ($tasks) {
            $tasks | Unregister-ScheduledTask -Confirm:$false -ErrorAction Stop
            $taskCount = ($tasks | Measure-Object).Count
            Write-Host "Removed $taskCount task(s) from: $taskPath" -ForegroundColor Magenta
        } 
    }
    catch {
        Write-Host "Could not remove tasks from: $taskPath" -ForegroundColor Red
    } 
}
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "DisableAIDataAnalysis" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "AllowRecallEnablement" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" /v "TurnOffSavingSnapshots" /t REG_DWORD /d 1 /f
