Write-Host '-- Removing AI from Paint' -ForegroundColor Magenta
$paintAI = @("DisableCocreator", "DisableGenerativeFill", "DisableImageCreator", "DisableGenerativeErase", "DisableRemoveBackground")
foreach ($key in $paintAI) {
    Set-RegValue -Path 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Paint' -Name "$key" -Value 1
}
