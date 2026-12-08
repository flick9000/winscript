Write-Host '-- Disabling Core Isolation' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\System\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity' -Name 'Enabled' -Value 0
