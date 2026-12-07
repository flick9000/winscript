Write-Host '-- Disabling Fax and Scan' -ForegroundColor Magenta
dism /Online /Disable-Feature /FeatureName:FaxServicesClientPackage | Out-Null; if ($LASTEXITCODE -eq 0) { Write-Host "Successfully removed the feature: FaxServicesClientPackage" } else { Write-Host "Feature not found: FaxServicesClientPackage" }
