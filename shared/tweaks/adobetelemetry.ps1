Write-Host '-- Disabling Adobe Telemetry' -ForegroundColor Magenta
try {
    Invoke-WebRequest -Uri "https://a.dove.isdumb.one/list.txt" -OutFile "$env:TEMP\list.txt" -ErrorAction Stop
    Write-Host "Added Adobe block entries to the hosts file."
    Get-Content "$env:TEMP\list.txt" | Add-Content -Path "$env:windir\System32\drivers\etc\hosts"
    Remove-Item "$env:TEMP\list.txt" -Force
} catch {
    Write-Host "Failed to download the list from the specified URL."
}
