Write-Host '-- Uninstalling OneDrive' -ForegroundColor Magenta
Stop-Process -Name OneDrive, FileCoAuth -Force
$onedriveUninstaller = "$env:SystemRoot\System32\OneDriveSetup.exe"
if (Test-Path $onedriveUninstaller) {
    Start-Process -FilePath $onedriveUninstaller -ArgumentList "/uninstall" -Wait
    Write-Host "Uninstalled OneDrive using the official installer."
}
$onedrivePaths = @(
    "$env:LOCALAPPDATA\OneDrive",
    "$env:LOCALAPPDATA\Microsoft\OneDrive",
    "$env:ProgramData\Microsoft OneDrive",
    "$env:SystemDrive\OneDriveTemp",
    "HKCU:\Software\Microsoft\OneDrive",
    "Registry::HKEY_CLASSES_ROOT\WOW6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}",
    "Registry::HKEY_CLASSES_ROOT\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}"
)
foreach ($path in $onedrivePaths) {
    if (Test-Path -Path $path) {
        Remove-Item -Path $path -Recurse -Force
        Write-Host "Removed: '$path'."
    }
}
Remove-Item "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\OneDrive*.lnk" -Force
Remove-Item "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\OneDrive*.lnk" -Force
Get-ScheduledTask -TaskPath '\' -TaskName 'OneDrive*' -ErrorAction SilentlyContinue | Unregister-ScheduledTask -Confirm:$false -ErrorAction SilentlyContinue
