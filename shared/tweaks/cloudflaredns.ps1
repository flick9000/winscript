Write-Host '-- Setting Cloudflare DNS' -ForegroundColor Magenta
$dns = '1.1.1.1', '1.0.0.1'
$adapters = Get-NetAdapter | Where-Object Status -eq 'Up'

if (-not $adapters) {
    Write-Host 'No active network adapter found.'
} else {
    foreach ($adapter in $adapters) {
        $current = (Get-DnsClientServerAddress -InterfaceAlias $adapter.Name -AddressFamily IPv4).ServerAddresses
        if (-not (Compare-Object $current $dns)) {
            Write-Host "$($adapter.Name): Cloudflare DNS is already set."
            continue
        }
        try {
            Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $dns -ErrorAction Stop
            Write-Host "$($adapter.Name): DNS set to Cloudflare DNS."
        } catch {
            Write-Host "$($adapter.Name): failed to set DNS: $($_.Exception.Message)" -ForegroundColor Red
        }
    }
}
