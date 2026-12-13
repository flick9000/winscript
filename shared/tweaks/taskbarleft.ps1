Write-Host '-- Moving Taskbar Icons to the Left' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'TaskbarAl' -Value 0
