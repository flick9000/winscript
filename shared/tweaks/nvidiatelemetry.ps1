Write-Host '-- Disabling NVIDIA Telemetry' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\NVIDIA Corporation\NvControlPanel2\Client" /v "OptInOrOutPreference" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID44231" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID64640" /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\NVIDIA Corporation\Global\FTS" /v "EnableRID66610" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Global\Startup" /v "SendTelemetryData" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\nvlddmkm\Parameters\Global\Startup\SendTelemetryData" /ve /t REG_DWORD /d 0 /f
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
