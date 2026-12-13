Write-Host '-- Uninstalling Edge' -ForegroundColor Magenta
$edgePath = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application"
$edgeSetup = Get-ChildItem "$edgePath\*\Installer\setup.exe" -ErrorAction SilentlyContinue | Select-Object -First 1

if ($edgeSetup) {
    Stop-Process "msedge", "MicrosoftEdgeUpdate" -Force
    New-Item "$env:SystemRoot\SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe\MicrosoftEdge.exe" -Force | Out-Null
    $p = Start-Process $edgeSetup.FullName -ArgumentList '--uninstall --system-level --force-uninstall --delete-profile' -Wait -PassThru

    if (Test-Path "$edgePath\msedge.exe") {
        Write-Host "Failed to remove Edge (code $($p.ExitCode))."
    } else {
        Write-Host 'Removed Microsoft Edge.'
    }
} else {
    Write-Host 'Edge is not installed.'
}
