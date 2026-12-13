Write-Host '-- Disabling Biometrics (Breaks Windows Hello)' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Biometrics' -Name 'Enabled' -Value 0
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\Microsoft\Biometrics\Credential Provider' -Name 'Enabled' -Value 0
