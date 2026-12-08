Write-Host '-- Disabling Cloud-Based Speech Recognition' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy' -Name 'HasAccepted' -Value 0
