Write-Host '-- Disabling Internet Explorer' -ForegroundColor Magenta
dism /online /Disable-Feature /FeatureName:Internet-Explorer-Optional-amd64 | Out-Null; if ($LASTEXITCODE -eq 0) { Write-Host "Successfully removed the feature: Internet-Explorer-Optional-amd64" } else { Write-Host "Feature not found: Internet-Explorer-Optional-amd64" }
