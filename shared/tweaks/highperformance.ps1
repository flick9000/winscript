Write-Host '-- Enabling the High Performance Power Plan' -ForegroundColor Magenta
$highPlanGUID = '8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
$allSchemes = powercfg -list
if ($allSchemes -match $highPlanGUID) {
    Write-Host "The 'High Performance' power plan already exists."
} else {
    $output = powercfg -duplicatescheme $highPlanGUID 2>&1
    if ($output -match 'Unable to create a new power scheme' -or $output -match 'The power scheme, subgroup or setting specified does not exist') {
        powercfg -RestoreDefaultSchemes
    }
}
powercfg -setactive $highPlanGUID
