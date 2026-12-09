function Set-RegValue {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][AllowEmptyString()][string]$Name,
        [AllowNull()][AllowEmptyString()]$Value,
        [ValidateSet('REG_SZ', 'REG_DWORD', 'REG_QWORD', 'REG_EXPAND_SZ', 'REG_MULTI_SZ', 'REG_BINARY')][string]$Type = 'REG_DWORD'
    )

    $Path = $Path -replace '^([A-Z]+):', '$1'
    $n = @(if ($Name -in '', '(Default)') { '/ve' } else { '/v', $Name })
    $out = reg add $Path @n /t $Type /d $(if ($null -eq $Value -or ($Value -is [string] -and $Value -eq '')) { if ($PSVersionTable.PSVersion.Major -ge 7) { '' } else { '""' } } else { $Value }) /f 2>&1

    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to set '$Path\$Name' to '$Value': $out" -ForegroundColor Red
    }
    else {
        Write-Host "Set '$Path\$Name' to '$Value'."
    }
}
