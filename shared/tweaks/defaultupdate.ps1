Write-Host '-- Restoring Default Windows Update Settings' -ForegroundColor Magenta
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" -Recurse -Force
$defaultUpdateServices = @("bits", "wuauserv", "usosvc", "WaaSMedicSvc")
foreach ($service in $defaultUpdateServices) {
    reg add "HKLM\SYSTEM\CurrentControlSet\Services\$service" /v Start /t REG_DWORD /d 3 /f | Out-Null
    Write-Host "Restored Windows Update service: '$service'."
}
$defaultUpdateTasks = @(
    '\Microsoft\Windows\InstallService\',
    '\Microsoft\Windows\UpdateOrchestrator\',
    '\Microsoft\Windows\UpdateAssistant\',
    '\Microsoft\Windows\WaaSMedic\',
    '\Microsoft\Windows\WindowsUpdate\',
    '\Microsoft\WindowsUpdate\'
)
foreach ($task in $defaultUpdateTasks) { 
    Get-ScheduledTask -TaskPath "$task*" | Enable-ScheduledTask
    Write-Host "Restored Windows Update task: '$task'."
}
