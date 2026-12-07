Write-Host '-- Deleting Temp files' -ForegroundColor Magenta
Remove-Item -Path "$env:SystemDrive\Windows\Temp\*" -Recurse -Force
Remove-Item -Path "$env:LOCALAPPDATA\Temp\*" -Recurse -Force
Remove-Item -Path "$env:SystemDrive\Windows\Prefetch\*" -Recurse -Force
