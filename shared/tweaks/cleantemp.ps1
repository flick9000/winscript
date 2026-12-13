Write-Host '-- Deleting Temp Files' -ForegroundColor Magenta
$tempFolders = @(
    "$Env:SystemRoot\Temp\*",
    "$env:LOCALAPPDATA\Temp\*",
    "$Env:SystemRoot\Prefetch\*"
)

foreach ($folder in $tempFolders) {
    Remove-Item -Path $folder -Recurse -Force
    Write-Host "Cleared: '$folder'."
}
