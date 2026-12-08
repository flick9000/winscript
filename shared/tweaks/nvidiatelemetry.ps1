Write-Host '-- Disabling NVIDIA Telemetry' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client' -Name 'OptInOrOutPreference' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS' -Name 'EnableRID44231' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS' -Name 'EnableRID64640' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS' -Name 'EnableRID66610' -Value 0
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup' -Name 'SendTelemetryData' -Value 0
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Parameters\Global\Startup\SendTelemetryData' -Name '' -Value 0
$nvidiaTasks = @(
    "NvTmMon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}",
    "NvTmRep_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}",
    "NvTmRepOnLogon_{B2FE1952-0186-46C3-BAEC-A80AA35AC5B8}"
)
foreach ($task in $nvidiaTasks) {
    $result = Disable-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue
    if ($result -and $result.State -eq 'Disabled') {
        Write-Host "Disabled: $task."
    }
}
Set-Service -Name "NvTelemetryContainer" -StartupType Disabled
Write-Host "Set service 'NvTelemetryContainer' startup type to disabled."
