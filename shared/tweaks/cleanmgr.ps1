Write-Host '-- Running Disk Cleanup' -ForegroundColor Magenta
$number = '1337'
$categories = 'Temporary Files', 'Recycle Bin', 'Update Cleanup', 'Thumbnail Cache', 'Windows Error Reporting Files', 'Delivery Optimization Files', 'D3D Shader Cache', 'Temporary Setup Files'
$path = 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches'

foreach ($category in $categories) { 
    Set-RegValue -Path "$path\$category" -Name "StateFlags$number" -Value 2
}

Start-Process cleanmgr "/sagerun:$number" -Wait

foreach ($category in $categories) { 
    reg delete "$path\$category" /v "StateFlags$number" /f | Out-Null
}
