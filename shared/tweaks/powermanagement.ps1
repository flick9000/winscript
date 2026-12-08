Write-Host '-- Disabling PCI Express Link State Power Management' -ForegroundColor Magenta
powercfg /SETACVALUEINDEX SCHEME_CURRENT 501a4d13-42af-4429-9fd1-a8218c268e20 ee12f906-d277-404b-b6da-e5fa1a576df5 0
Write-Host "Disabled PCI Express Link State Power Management."
