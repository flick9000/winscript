Write-Host '-- Setting AdGuard DNS' -ForegroundColor Magenta
$dns = '94.140.14.14', '94.140.15.15'
$adapters = Get-NetAdapter | Where-Object Status -eq 'Up'

if (-not $adapters) {
    Write-Host 'No active network adapter found.'
} else {
    foreach ($adapter in $adapters) {
        $current = (Get-DnsClientServerAddress -InterfaceAlias $adapter.Name -AddressFamily IPv4).ServerAddresses
        if (-not (Compare-Object $current $dns)) {
            Write-Host "$($adapter.Name): AdGuard DNS is already set."
            continue
        }
        try {
            Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $dns -ErrorAction Stop
            Write-Host "$($adapter.Name): DNS set to AdGuard DNS."
        } catch {
            Write-Host "$($adapter.Name): failed to set DNS: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}
