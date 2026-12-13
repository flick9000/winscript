Write-Host '-- Disabling Hibernation' -ForegroundColor Magenta
$enabled = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' -Name HibernateEnabled -ErrorAction SilentlyContinue).HibernateEnabled

if ($enabled -eq 1) {
    powercfg /h off
    if ($LASTEXITCODE -eq 0) {
        Write-Host 'Hibernation is disabled.' 
    } else { 
        Write-Host 'Failed to disable hibernation.'
    }
} else {
    Write-Host 'Hibernation is already disabled.'
}
