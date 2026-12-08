Write-Host '-- Disabling Windows Update' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v "DODownloadMode" /t REG_DWORD /d 99 /f
Write-Host "Disabling Windows Update services."
$updateServices = @("BITS", "wuauserv", "UsoSvc", "WaaSMedicSvc")
foreach ($service in $updateServices) {
    Stop-Service -Name $service -Force
    reg add "HKLM\SYSTEM\CurrentControlSet\Services\$service" /v Start /t REG_DWORD /d 4 /f | Out-Null
    Write-Host "Set service '$service' startup type to disabled."
}
Remove-Item -Path "$env:SystemDrive\Windows\SoftwareDistribution\Download\*" -Recurse -Force
Write-Host "Disabling Windows Update scheduled tasks."
$disableUpdateTasks = @(
    '\Microsoft\Windows\InstallService\',
    '\Microsoft\Windows\UpdateOrchestrator\',
    '\Microsoft\Windows\UpdateAssistant\',
    '\Microsoft\Windows\WaaSMedic\',
    '\Microsoft\Windows\WindowsUpdate\',
    '\Microsoft\WindowsUpdate\'
)
foreach ($task in $disableUpdateTasks) {
    $result = Disable-ScheduledTask -TaskPath $task -ErrorAction SilentlyContinue
    if ($result -and $result.State -eq 'Disabled') {
        Write-Host "Disabled: $task."
    }
}
