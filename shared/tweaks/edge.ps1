Write-Host '-- Uninstalling Edge' -ForegroundColor Magenta
$Path = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application"
$Setup = Get-ChildItem "$Path\*\Installer\setup.exe" -ErrorAction SilentlyContinue | Select-Object -First 1

if (-not $Setup) {
    Write-Host 'Edge is not installed.'
} else {
    Stop-Process "msedge", "MicrosoftEdgeUpdate" -Force
    New-Item "$env:SystemRoot\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe\MicrosoftEdge.exe" -Force | Out-Null
    $p = Start-Process $Setup.FullName -ArgumentList '--uninstall --system-level --force-uninstall --delete-profile' -Wait -PassThru

    if (Test-Path "$Path\msedge.exe") {
        Write-Host "Failed to remove Edge (code $($p.ExitCode))."
    } else {
        Write-Host 'Removed Microsoft Edge.'
    }
}
