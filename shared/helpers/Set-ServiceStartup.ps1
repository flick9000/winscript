function Set-ServiceStartup {
    param(
        [Parameter(Mandatory)][string[]]$Name,
        [Parameter(Mandatory)][ValidateSet('Automatic', 'Manual', 'Disabled')][string]$Type,
        [switch]$Stop
    )

    foreach ($n in $Name) {
        $services = @(Get-Service -Name $n -ErrorAction SilentlyContinue)
        if (-not $services) {
            Write-Host "Service '$n' not found."
            continue
        }

        foreach ($s in $services) {
            if ($Stop -and $s.Status -ne 'Stopped') {
                try {
                    Stop-Service -InputObject $s -Force -ErrorAction Stop
                    Write-Host "Stopped service '$($s.Name)'."
                }
                catch {
                    Write-Host "Failed to stop service '$($s.Name)': $($_.Exception.Message)"
                }
            }

            try {
                if ($s.StartType -eq $Type) {
                    Write-Host "Service '$($s.Name)' type is already $($Type.ToLower())."
                }
                else {
                    Set-Service -Name $s.Name -StartupType $Type -ErrorAction Stop
                    Write-Host "Set service '$($s.Name)' startup type to $($Type.ToLower())."
                }
            }
            catch {
                Write-Host "Failed on service '$($s.Name)': $($_.Exception.Message)"
            }
        }
    }
}
