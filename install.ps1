# Velocodex installer for Windows x64.
# Usage (PowerShell):
#   irm https://raw.githubusercontent.com/ZFOURTYONE2716/velocodex/main/install.ps1 | iex
param(
    [string]$InstallDir = "$env:LOCALAPPDATA\Programs\velocodex",
    [string]$Version = "latest"
)
$ErrorActionPreference = "Stop"
$repo = "ZFOURTYONE2716/velocodex"
$asset = "velocodex-windows-x64.exe"
if ($Version -eq "latest") {
    $url = "https://github.com/$repo/releases/latest/download/$asset"
} else {
    $url = "https://github.com/$repo/releases/download/$Version/$asset"
}
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
$dest = Join-Path $InstallDir "velocodex.exe"
Write-Host "Downloading Velocodex ($asset)..."
Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
Unblock-File -Path $dest -ErrorAction SilentlyContinue
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (($userPath -split ';') -notcontains $InstallDir) {
    [Environment]::SetEnvironmentVariable("Path", ($userPath.TrimEnd(';') + ';' + $InstallDir), "User")
    Write-Host "Added $InstallDir to your user PATH. Restart your terminal."
}
& $dest --version
Write-Host "Installed: $dest"