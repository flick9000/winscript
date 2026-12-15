$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$repo = "flick9000/winscript"
$assetName = "winscript-portable.exe"
$apiUrl = "https://api.github.com/repos/$repo/releases/latest"
$scriptUrl = "https://winscript.cc/irm"
$workDir = Join-Path ([IO.Path]::GetTempPath()) "winscript-$([guid]::NewGuid().ToString('N'))"
$exePath = Join-Path $workDir $assetName

function Write-Status {
    param(
        [string]$Message = "",
        [ValidateSet("Info", "Ok", "Warn", "Error")][string]$Type = "Info"
    )
    $prefix = @{ Info = "[*]"; Ok = "[+]"; Warn = "[!]"; Error = "[x]" }[$Type]
    Write-Host "  $prefix " -ForegroundColor Magenta -NoNewline
    Write-Host $Message
}

$Logo = @"

 __        __ _         ____               _         _
 \ \      / /(_) _ __  / ___|   ___  _ __ (_) _ __  | |_
  \ \ /\ / / | || '_ \ \___ \  / __|| '__|| || '_ \ | __|
   \ V  V /  | || | | | ___) || (__ | |   | || |_) || |_
    \_/\_/   |_||_| |_||____/  \___||_|   |_|| .__/  \__|
                                             |_|
"@

try {
    Clear-Host
    Write-Host $Logo -ForegroundColor Magenta

    $principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
    if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
        Write-Status "Administrator privileges required. Requesting elevation..." Warn

        $shell = (Get-Process -Id $PID).Path
        $command = "irm $scriptUrl | iex; Write-Host ''; Write-Host '  Press Enter to close...' -ForegroundColor DarkGray; `$null = Read-Host"
        $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($command))
        $shellArgs = "-NoProfile -ExecutionPolicy Bypass -EncodedCommand $encoded"

        try {
            if (Get-Command wt.exe -ErrorAction SilentlyContinue) {
                Start-Process wt.exe -Verb RunAs -ArgumentList "new-tab `"$shell`" $shellArgs"
            } else {
                Start-Process $shell -Verb RunAs -ArgumentList $shellArgs
            }
        } catch {
            Write-Status "Elevation was cancelled. Please run the terminal as administrator." Error
            return
        }

        [Environment]::Exit(0)
    }

    $downloadUrl = "https://github.com/$repo/releases/latest/download/$assetName"
    $version = "latest"
    $expectedHash = $null

    Write-Status "Checking for the latest release..."
    try {
        $release = Invoke-RestMethod -Uri $apiUrl -TimeoutSec 15 -Headers @{
            "Accept"     = "application/vnd.github+json"
            "User-Agent" = "WinScript-Launcher"
        }
        $asset = $release.assets | Where-Object { $_.name -eq $assetName } | Select-Object -First 1
        if (-not $asset) { throw "Could not find $assetName in the latest release." }

        $downloadUrl = $asset.browser_download_url
        $version = $release.tag_name
        if ($asset.digest -like "sha256:*") { $expectedHash = $asset.digest.Substring(7) }
    } catch {
        Write-Status "GitHub API unavailable. Using direct link." Warn
    }

    New-Item -ItemType Directory -Path $workDir -Force | Out-Null
    Write-Status "Downloading WinScript $version..."
    Invoke-WebRequest -Uri $downloadUrl -OutFile $exePath -UseBasicParsing

    if ($expectedHash) {
        $actualHash = (Get-FileHash -Path $exePath -Algorithm SHA256).Hash
        if ($actualHash -ne $expectedHash) {
            throw "Checksum mismatch. The download may be corrupted or tampered with."
        }
        Write-Status "Checksum verified." Ok
    } else {
        Write-Status "No published checksum found, skipping verification." Warn
    }

    Write-Status "Starting WinScript..." Ok
    $proc = Start-Process -FilePath $exePath -Wait -PassThru
    if ($proc.ExitCode -ne 0) {
        Write-Status "WinScript exited with code $($proc.ExitCode)." Warn
    }

    Write-Host ""
    Write-Host "  Thanks for using WinScript!" -ForegroundColor Magenta
    Write-Host "  Enjoying it? Star the repo or support development:" -ForegroundColor DarkGray
    Write-Host "  https://ko-fi.com/flick9000" -ForegroundColor Cyan
    Write-Host ""
} catch {
    Write-Host ""
    Write-Status "Failed to download or run WinScript: $($_.Exception.Message)" Error
    Write-Host ""
} finally {
    if (Test-Path $workDir) { Remove-Item -Path $workDir -Recurse -Force -ErrorAction SilentlyContinue }
}
