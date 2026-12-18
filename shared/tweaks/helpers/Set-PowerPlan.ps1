function Set-PowerPlan {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)][string]$Name,
        [Parameter(Mandatory)][string]$Guid
    )

    if ((powercfg -getactivescheme) -match $Guid) {
        Write-Host "The '$Name' power plan is already active."
        return
    }

    $pattern = '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}'
    $list = powercfg -list
    $byName = $list | Where-Object { $_ -match [regex]::Escape("($Name)") } | Select-Object -First 1

    if ($list -match $Guid) {
        $target = $Guid
    } elseif ($byName) {
        $target = [regex]::Match($byName, $pattern).Value
        Write-Host "Found existing '$Name' power plan."
    } else {
        $out = powercfg -duplicatescheme $Guid $Guid 2>&1
        if ($LASTEXITCODE -ne 0) { 
            $out = powercfg -duplicatescheme $Guid 2>&1 
        }
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Failed to create the '$Name' power plan."
            return
        }
        $target = [regex]::Match("$out", $pattern).Value
        powercfg -changename $target $Name | Out-Null
        Write-Host "Created the '$Name' power plan."
    }

    powercfg -setactive $target
    if ($LASTEXITCODE -eq 0) { 
        Write-Host "Activated the '$Name' power plan." 
    } else { 
        Write-Host "Failed to activate the '$Name' power plan." 
    }
}
