Write-Host '-- Disabling Cloud-Based Speech Recognition' -ForegroundColor Magenta
reg add "HKCU\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy" /v "HasAccepted" /t REG_DWORD /d 0 /f
