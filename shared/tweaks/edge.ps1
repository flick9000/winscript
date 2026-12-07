Write-Host '-- Uninstalling Edge' -ForegroundColor Magenta
$Path = (Get-ChildItem "$env:SystemDrive\Program Files (x86)\Microsoft\Edge\Application\*\Installer\setup.exe")[0].FullName
New-Item "$env:SystemDrive\Windows\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe\MicrosoftEdge.exe" -Force | Out-Null
Start-Process $Path -ArgumentList '--uninstall --system-level --force-uninstall --delete-profile'
