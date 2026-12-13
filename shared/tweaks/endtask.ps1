Write-Host '-- Adding End Task to the Right-Click Menu' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings' -Name 'TaskbarEndTask' -Value 1
