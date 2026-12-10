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

    if (-not ((powercfg -list) -match $Guid)) {
        powercfg -duplicatescheme $Guid $Guid 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Failed to create the '$Name' power plan."
            return
        }
        powercfg -changename $Guid $Name | Out-Null
        Write-Host "Created the '$Name' power plan."
    }

    powercfg -setactive $Guid
    if ($LASTEXITCODE -eq 0) { Write-Host "Activated the '$Name' power plan." }
    else { Write-Host "Failed to activate the '$Name' power plan."}
}