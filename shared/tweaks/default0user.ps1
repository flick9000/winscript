Write-Host '-- Deleting the defaultuser0 Account' -ForegroundColor Magenta
if (Get-LocalUser -Name 'defaultuser0' -ErrorAction SilentlyContinue) {
    try {
        Remove-LocalUser -Name 'defaultuser0' -ErrorAction Stop
        Write-Host 'Deleted defaultuser0.'
    } catch {
        Write-Host "Failed to delete defaultuser0: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host "Account 'defaultuser0' does not exist, nothing to delete."
}
