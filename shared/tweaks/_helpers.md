```powershell
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' -Name 'AllowTelemetry' -Value 0

Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'InstallDir' -Value 'C:\MyApp' -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Empty'      -Value ''          -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Blob'       -Value '0100ff'    -Type REG_BINARY
```

```powershell
Set-ServiceStartup -Name 'Adobe*','SysMain' -Type Disabled -Stop
```
