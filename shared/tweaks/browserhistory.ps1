Write-Host '-- Clearing Browser History' -ForegroundColor Magenta
$browserPaths = @(
    "$env:LocalAppData\Google\Chrome\User Data\*\History*",
    "$env:LocalAppData\Google\Chrome\User Data\*\Cache\*",
    "$env:LocalAppData\Microsoft\Edge\User Data\*\History*",
    "$env:LocalAppData\Microsoft\Edge\User Data\*\Cache\*",
    "$env:LocalAppData\BraveSoftware\Brave-Browser\User Data\*\History*",
    "$env:LocalAppData\BraveSoftware\Brave-Browser\User Data\*\Cache\*",
    "$env:AppData\Mozilla\Firefox\Profiles\*.default*\places.sqlite*",
    "$env:AppData\Mozilla\Firefox\Profiles\*.default*\cache2\entries\*"
)

foreach ($path in $browserPaths) {
    if (-not (Test-Path $path)) { continue }
    try {
        Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
        Write-Host "Cleared: $path."
    } catch {
        Write-Host "Could not clear: $path."
    }
}
