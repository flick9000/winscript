Write-Host '-- Clearing Browser History' -ForegroundColor Magenta
$browserPaths = @(
    "$env:LocalAppData\Google\Chrome\User Data\Default\History",
    "$env:LocalAppData\Google\Chrome\User Data\Default\Cache\*",
    "$env:LocalAppData\Google\Chrome\User Data\Default\Network\Cookies",
    "$env:LocalAppData\Microsoft\Edge\User Data\Default\History",
    "$env:LocalAppData\Microsoft\Edge\User Data\Default\Cache\*",
    "$env:LocalAppData\Microsoft\Edge\User Data\Default\Network\Cookies",
    "$env:LocalAppData\BraveSoftware\Brave-Browser\User Data\Default\History",
    "$env:LocalAppData\BraveSoftware\Brave-Browser\User Data\Default\Cache\*",
    "$env:LocalAppData\BraveSoftware\Brave-Browser\User Data\Default\Network\Cookies",
    "$env:AppData\Mozilla\Firefox\Profiles\*.default*\places.sqlite",
    "$env:AppData\Mozilla\Firefox\Profiles\*.default*\cookies.sqlite",
    "$env:LocalAppData\Mozilla\Firefox\Profiles\*.default*\cache2\entries\*"
)
foreach ($path in $browserPaths) {
    if (Test-Path $path) {
        try {
            Remove-Item -Path $path -Recurse -Force -ErrorAction Stop
            Write-Host "Cleared: $path."
        }
        catch {
            Write-Host "Could not clear: $path."
        }
    }
}
