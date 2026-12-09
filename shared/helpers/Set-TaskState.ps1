function Set-TaskState {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)] [string[]]$Name,
        [Parameter(Mandatory)] [ValidateSet('Enable', 'Disable', 'Remove')] [string]$Action
    )

    foreach ($n in $Name) {
        $tasks = @(
            if ($n.EndsWith('\')) {
                Get-ScheduledTask -TaskPath "$n*" -ErrorAction SilentlyContinue
            }
            elseif ($n.StartsWith('\')) {
                $i = $n.LastIndexOf('\')
                Get-ScheduledTask -TaskPath $n.Substring(0, $i + 1) -TaskName $n.Substring($i + 1) -ErrorAction SilentlyContinue
            }
            else {
                Get-ScheduledTask -TaskName $n -ErrorAction SilentlyContinue
            }
        )

        if (-not $tasks) {
            continue
        }

        foreach ($t in $tasks) {
            $full = "$($t.TaskPath)$($t.TaskName)"
            try {
                switch ($Action) {
                    'Disable' {
                        if ($t.State -eq 'Disabled') {
                            Write-Host "Task '$full' is already disabled."
                        }
                        else {
                            Disable-ScheduledTask -InputObject $t -ErrorAction Stop | Out-Null
                            Write-Host "Disabled task: '$full'."
                        }
                    }
                    'Enable' {
                        if ($t.State -ne 'Disabled') {
                            Write-Host "Task '$full' is already enabled."
                        }
                        else {
                            Enable-ScheduledTask -InputObject $t -ErrorAction Stop | Out-Null
                            Write-Host "Enabled task: '$full'."
                        }
                    }
                    'Remove' {
                        Unregister-ScheduledTask -InputObject $t -Confirm:$false -ErrorAction Stop
                        Write-Host "Removed task: '$full'."
                    }
                }
            }
            catch {
                Write-Host "Failed to $($Action.ToLower()) task '$full': $($_.Exception.Message)"
            }
        }
    }
}
