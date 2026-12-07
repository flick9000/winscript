Write-Host '-- Restoring Default Windows Update Settings' -ForegroundColor Magenta
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Device Metadata" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DriverSearching" -Recurse -Force
Remove-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" -Recurse -Force
Write-Host "Re-enabling WU services"
$defaultUpdateServices = @("bits", "wuauserv", "usosvc", "WaaSMedicSvc")
foreach ($service in $defaultUpdateServices) {
    Set-Service -Name $service -StartupType Manual
    Write-Host "Set service '$service' startup type to manual."
}
Write-Host "Re-enabling WU scheduled tasks"
$defaultUpdateTasks = @(
    '\Microsoft\Windows\InstallService\',
    '\Microsoft\Windows\UpdateOrchestrator\',
    '\Microsoft\Windows\UpdateAssistant\',
    '\Microsoft\Windows\WaaSMedic\',
    '\Microsoft\Windows\WindowsUpdate\',
    '\Microsoft\WindowsUpdate\'
)
foreach ($path in $defaultUpdateTasks) { 
    Get-ScheduledTask -TaskPath "$path*" | Enable-ScheduledTask
}
Write-Host "Resetting Windows local security policies to default"
secedit /configure /cfg "$Env:SystemRoot\inf\defltbase.inf" /db defltbase.sdb
