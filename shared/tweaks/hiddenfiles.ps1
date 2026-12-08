Write-Host '-- Showing Hidden Files' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'Hidden' -Value 1
