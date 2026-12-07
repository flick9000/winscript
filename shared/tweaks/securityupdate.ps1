Write-Host '-- Delaying feature updates by 1 year' -ForegroundColor Magenta
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /f
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "BranchReadinessLevel" /t REG_DWORD /d "20" /f
reg add "HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" /v "DeferFeatureUpdatesPeriodInDays" /t REG_DWORD /d "365" /f
