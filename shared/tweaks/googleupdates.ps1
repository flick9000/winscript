Write-Host '-- Disabling Google Updates' -ForegroundColor Magenta
$googleTasks = @("gupdate", "gupdatem")
foreach ($task in $googleTasks) {
    Set-Service -Name $task -StartupType Disabled
    Write-Host "Set service '$task' startup type to disabled."
}
