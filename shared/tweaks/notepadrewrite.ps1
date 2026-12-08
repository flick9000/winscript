Write-Host '-- Removing AI from Notepad' -ForegroundColor Magenta
Set-RegValue -Path 'HKLM\SOFTWARE\Policies\WindowsNotepad' -Name 'DisableAIFeatures' -Value 1
Set-RegValue -Path 'HKCU\Software\Microsoft\Notepad' -Name 'ShowRewriteButton' -Value 0
