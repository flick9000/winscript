Write-Host '-- Removing AI from Notepad' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\WindowsNotepad' -Name 'DisableAIFeatures' -Value 1
