Write-Host '-- Setting Google DNS' -ForegroundColor Magenta
$dns = '8.8.8.8', '8.8.4.4'
$adapters = Get-NetAdapter | Where-Object Status -eq 'Up'

if (-not $adapters) {
    Write-Host 'No active network adapter found.'
} else {
    foreach ($adapter in $adapters) {
        $current = (Get-DnsClientServerAddress -InterfaceAlias $adapter.Name -AddressFamily IPv4).ServerAddresses
        if (-not (Compare-Object $current $dns)) {
            Write-Host "$($adapter.Name): Google DNS is already set."
            continue
        }
        try {
            Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $dns -ErrorAction Stop
            Write-Host "$($adapter.Name): DNS set to Google DNS."
        } catch {
            Write-Host "$($adapter.Name): failed to set DNS: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}
