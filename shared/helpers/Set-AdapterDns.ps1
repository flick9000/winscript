function Set-AdapterDns {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Name,
        [Parameter(Mandatory)][string]$Primary,
        [Parameter(Mandatory)][string]$Secondary
    )

    $dns = @($Primary, $Secondary)
    $adapters = @(Get-NetAdapter -Physical | Where-Object Status -eq 'Up')

    if (-not $adapters) {
        Write-Host 'No active network adapter found.'
        return
    }

    foreach ($adapter in $adapters) {
        $current = @((Get-DnsClientServerAddress -InterfaceAlias $adapter.Name -AddressFamily IPv4).ServerAddresses)
        if (($current -join ',') -eq ($dns -join ',')) {
            Write-Host "$($adapter.Name): '$Name' DNS is already set."
            continue
        }
        try {
            Set-DnsClientServerAddress -InterfaceAlias $adapter.Name -ServerAddresses $dns -ErrorAction Stop
            Write-Host "$($adapter.Name): DNS set to '$Name'."
        } catch {
            Write-Host "$($adapter.Name): failed to set DNS: $($_.Exception.Message)"
        }
    }
}
