Write-Host '-- Disabling Voice Activation Access' -ForegroundColor Magenta
Set-RegValue -Path 'HKCU\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps' -Name 'AgentActivationEnabled' -Value 0
