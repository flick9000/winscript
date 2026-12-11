Write-Host '-- Removing AI Files' -ForegroundColor Magenta
$aiPaths = @(
    "$env:ProgramFiles\WindowsApps\Microsoft.Copilot*",
    "$env:ProgramFiles\WindowsApps\Microsoft.Windows.Ai*",
    "$env:LocalAppData\Packages\Microsoft.Copilot*",
    "$env:LocalAppData\Packages\Microsoft.Windows.Ai*",
    "$env:SystemRoot\SystemApps\Microsoft.Windows.Copilot*",
    "$env:windir\InboxApps\*Copilot*",
    "$env:ProgramFiles\Microsoft Office\root\vfs\ProgramFilesCommonX64\Microsoft Shared\Office16\AI",
    "$env:ProgramFiles\Microsoft Office\root\vfs\ProgramFilesCommonX86\Microsoft Shared\Office16\AI",
    "$env:ProgramFiles\Microsoft Office\root\Office16\AI",
    "$env:ProgramFiles\Microsoft Office\root\vfs\ProgramFilesCommonX64\Microsoft Shared\Office16\ActionsServer",
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\*.*.*.*\copilot_provider_msix",
    "${env:ProgramFiles(x86)}\Microsoft\EdgeWebView\Application\*.*.*.*\copilot_provider_msix",
    "${env:ProgramFiles(x86)}\Microsoft\EdgeCore\*.*.*.*\copilot_provider_msix"
)

foreach ($path in $aiPaths) {
    if (Test-Path $path) {
        try {
            takeown /f $path | Out-Null
            icacls $path /grant *S-1-5-32-544:F | Out-Null
            Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
            Write-Host "Removed: '$path'."
        } catch {
            Write-Host "Could not remove: '$path'."
        }
    }
}

$aiDlls = @(
    "$env:SystemRoot\System32\Windows.AI.MachineLearning.dll",
    "$env:SystemRoot\SysWOW64\Windows.AI.MachineLearning.dll",
    "$env:SystemRoot\System32\Windows.AI.MachineLearning.Preview.dll",
    "$env:SystemRoot\SysWOW64\Windows.AI.MachineLearning.Preview.dll",
    "$env:SystemRoot\System32\SettingsHandlers_Copilot.dll",
    "$env:SystemRoot\System32\SettingsHandlers_A9.dll",
    "$env:SystemRoot\System32\Windows.AI.Agents.dll",
    "$env:SystemRoot\SysWOW64\Windows.AI.Agents.dll",
    "$env:SystemRoot\System32\Windows.Internal.AI.PlatformCapability.dll",
    "$env:SystemRoot\SysWOW64\Windows.Internal.AI.PlatformCapability.dll",
    "${env:ProgramFiles(x86)}\EdgeUpdate\CopilotUpdate.exe",
    "${env:ProgramFiles(x86)}\EdgeUpdate\*\CopilotUpdate.exe",
    "${env:ProgramFiles(x86)}\*\Application\*\Installer\copilot_setup.exe",
    "${env:ProgramFiles(x86)}\*\*\Installer\copilot_setup.exe"
)

foreach ($path in $aiDlls) {
    if (Test-Path $path) {
        try {
            takeown /f $path | Out-Null
            icacls $path /grant *S-1-5-32-544:F | Out-Null
            Remove-Item -Path $path -Force -ErrorAction Stop
            Write-Host "Removed: '$path'."

        } catch {
            Write-Host "Could not remove: '$path'."
        }
    }
}
