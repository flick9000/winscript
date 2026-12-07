Write-Host '-- Disabling Adobe Updates' -ForegroundColor Magenta
$result = Disable-ScheduledTask -TaskName "\Adobe Acrobat Update Task" -ErrorAction SilentlyContinue
if ($result -and $result.State -eq 'Disabled') {
    Write-Host "Disabled: \Adobe Acrobat Update Task."
}
$adobeTasks = @("AdobeARMservice","adobeupdateservice")
foreach ($task in $adobeTasks) {
    Set-Service -Name $task -StartupType Disabled
    Write-Host "Set service '$service' startup type to disabled."
}
