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
        $appxPackages = @(Get-AppxPackage $package -AllUsers -ErrorAction SilentlyContinue)
        $provisionedPackages = @()
        if ($IncludeProvisioned) {
            $provisionedPackages = @($provisioned | Where-Object DisplayName -like $package)
        }

        if (-not $appxPackages -and -not $provisionedPackages) {
            Write-Host "Package not found: '$package'."
            continue
        }

        foreach ($appx in $appxPackages) {
            try {
                $appx | Remove-AppxPackage -AllUsers -ErrorAction Stop
                Write-Host "Removed AppxPackage: '$($appx.Name)'."
            } catch {
                Write-Host "Failed to remove AppxPackage '$($appx.Name)': $($_.Exception.Message)."
            }
        }

        foreach ($prov in $provisionedPackages) {
            try {
                $prov | Remove-AppxProvisionedPackage -Online -ErrorAction Stop | Out-Null
                Write-Host "Removed AppxProvisionedPackage: '$($prov.DisplayName)'."
            } catch {
                Write-Host "Failed to remove AppxProvisionedPackage '$($prov.DisplayName)': $($_.Exception.Message)."
            }
        }
    }
}
