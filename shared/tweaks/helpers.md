```powershell
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' -Name 'AllowTelemetry' -Value 0

Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'InstallDir' -Value 'C:\MyApp' -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Empty'      -Value ''          -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Blob'       -Value '0100ff'    -Type REG_BINARY

$p = 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection'

Set-RegValues @(
    @{ Path = $p; Name = 'AllowTelemetry';        Value = 0 }
    @{ Path = $p; Name = 'DoNotShowFeedbackNotifications'; Value = 1 }
    @{ Path = 'HKCU\Software\MyApp'; Name = 'Theme'; Value = 'dark'; Type = 'REG_SZ' }
)
```
