function Remove-Packages {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string[]]$Packages,
        [switch]$IncludeProvisioned
    )
    
    $provisioned = @()
    if ($IncludeProvisioned) {
        $provisioned = Get-AppxProvisionedPackage -Online
    }

    foreach ($package in $Packages) {
        if ($IncludeProvisioned) {
            $provisionedPackages = @($provisioned | Where-Object DisplayName -like $package)
            foreach ($prov in $provisionedPackages) {
                try {
                    $prov | Remove-AppxProvisionedPackage -Online -ErrorAction Stop | Out-Null
                    Write-Host "Removed AppxProvisionedPackage: '$($prov.DisplayName)'."
                } catch {
                    Write-Host "Failed to remove AppxProvisionedPackage '$($prov.DisplayName)': $($_.Exception.Message)."
                }
            }
        }
        $appxPackages = @(Get-AppxPackage -Name $package -AllUsers -ErrorAction SilentlyContinue)
        foreach ($appx in $appxPackages) {
            try {
                $appx | Remove-AppxPackage -AllUsers -ErrorAction Stop
                Write-Host "Removed AppxPackage: '$($appx.Name)'."
            } catch {
                Write-Host "Failed to remove AppxPackage '$($appx.Name)': $($_.Exception.Message)."
            }
        }
    }
}
