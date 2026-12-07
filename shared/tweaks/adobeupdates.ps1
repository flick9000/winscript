Write-Host '-- Disabling Adobe Updates' -ForegroundColor Magenta
$result = Disable-ScheduledTask -TaskName "\Adobe Acrobat Update Task" -ErrorAction SilentlyContinue
if ($result -and $result.State -eq 'Disabled') {
    Write-Host "Disabled: \Adobe Acrobat Update Task."
}
Set-Service -Name "AdobeARMservice" -StartupType Disabled
Set-Service -Name "adobeupdateservice" -StartupType Disabled
