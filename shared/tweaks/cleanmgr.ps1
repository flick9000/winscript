$number = '1337'
$categories = 'Temporary Files', 'Recycle Bin', 'Update Cleanup', 'Thumbnail Cache', 'Windows Error Reporting Files', 'Delivery Optimization Files', 'D3D Shader Cache', 'Temporary Setup Files'
$path = 'HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches'

foreach ($category in $categories) { 
    reg add "$path\$category" /v "StateFlags$number" /t REG_DWORD /d 2 /f | Out-Null
}
Start-Process cleanmgr "/sagerun:$number" -Wait
foreach ($category in $categories) { 
    reg delete "$path\$category" /v "StateFlags$number" /f | Out-Null
}
