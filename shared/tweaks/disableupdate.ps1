Write-Host '-- Disabling Windows Update' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU' -Name 'NoAutoUpdate' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU' -Name 'AUOptions' -Value 1
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config' -Name '' -Value '' -Type REG_SZ
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization' -Name 'DODownloadMode' -Value 99
Write-Host "Disabling Windows Update services."
$updateServices = @("BITS", "wuauserv", "UsoSvc", "WaaSMedicSvc")
foreach ($service in $updateServices) {
    Stop-Service -Name $service -Force
    Set-RegValue -Path "HKLM\SYSTEM\CurrentControlSet\Services\$service" -Name 'Start' -Value 4
}
Remove-Item -Path "$Env:SystemRoot\SoftwareDistribution\Download\*" -Recurse -Force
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
