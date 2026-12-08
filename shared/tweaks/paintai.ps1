Write-Host '-- Removing AI from Paint' -ForegroundColor Magenta
$paintAI = @("DisableCocreator", "DisableGenerativeFill", "DisableImageCreator", "DisableGenerativeErase", "DisableRemoveBackground")
foreach ($key in $paintAI) {
    reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint" /v $key /t REG_DWORD /d 1 /f | Out-Null
    Write-Host "Set '$key' to 1."
}
