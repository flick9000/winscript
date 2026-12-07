Write-Host '-- Deleting Temp Files' -ForegroundColor Magenta
$tempFolders = @(
    "$env:SystemDrive\Windows\Temp\*",
    "$env:LOCALAPPDATA\Temp\*",
    "$env:SystemDrive\Windows\Prefetch\*"
)
foreach ($folder in $tempFolders) {
    Remove-Item -Path $folder -Recurse -Force
    Write-Host "Cleared: $folder."
}
