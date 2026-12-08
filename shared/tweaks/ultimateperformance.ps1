Write-Host '-- Enabling the Ultimate Performance Power Plan' -ForegroundColor Magenta
$ultimateGUID = 'e9a42b02-d5df-448d-aa00-03f14749eb61'
$allSchemes = powercfg -list
if ($allSchemes -match $ultimateGUID) {
    Write-Host "The 'Ultimate Performance' power plan already exists."
} else {
    $output = powercfg -duplicatescheme $ultimateGUID 2>&1
    if ($output -match 'Unable to create a new power scheme' -or $output -match 'The power scheme, subgroup or setting specified does not exist') {
        powercfg -RestoreDefaultSchemes
    }
}
powercfg -setactive $ultimateGUID
