Write-Host '-- Disabling Google Updates' -ForegroundColor Magenta
$googleTasks = @("gupdate","gupdatem")
foreach ($task in $googleTasks) {
    Set-Service -Name $task -StartupType Disabled
}