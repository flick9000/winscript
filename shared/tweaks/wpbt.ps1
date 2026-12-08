Write-Host '-- Disabling the Windows Platform Binary Table' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SYSTEM\CurrentControlSet\Control\Session Manager' -Name 'DisableWpbtExecution' -Value 1
