Write-Host '-- Uninstalling Widgets' -ForegroundColor Magenta
Remove-Packages -Packages "*WebExperience*"
Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.Client.WebExperience_cw5n1h2txyewy' -Name '' -Value '' -Type REG_SZ
