# Usage examples of helper functions in MockupCode.astro

## Set-RegValue

```powershell
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection' -Name 'AllowTelemetry' -Value 0

Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'InstallDir' -Value 'C:\MyApp' -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Empty'      -Value ''          -Type REG_SZ
Set-RegValue -Path 'HKCU\Software\MyApp' -Name 'Blob'       -Value '0100ff'    -Type REG_BINARY
```

## Set-ServiceStartup

```powershell
Set-ServiceStartup -Name 'Adobe*','SysMain' -Type Disabled -Stop
```

## Remove-Packages

```powershell
$aiPackages = @(
    'Microsoft.Windows.Ai.Copilot.Provider',
    'Microsoft.Copilot',
    'Microsoft.WindowsAiFoundation',
    'Microsoft.Windows.Recall'
)
Remove-Packages -Packages $aiPackages
```
