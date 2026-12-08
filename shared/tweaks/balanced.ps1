Write-Host '-- Enabling the Balanced Power Plan' -ForegroundColor Magenta
$balancedGUID = '381b4222-f694-41f0-9685-ff5bb260df2e'
$allSchemes = powercfg -list
if ($allSchemes -match $balancedGUID) {
    Write-Host "The 'Balanced' power plan already exists."
} else {
    $output = powercfg -duplicatescheme $balancedGUID 2>&1
    if ($output -match 'Unable to create a new power scheme' -or $output -match 'The power scheme, subgroup or setting specified does not exist') {
        powercfg -RestoreDefaultSchemes
    }
}
powercfg -setactive $balancedGUID
