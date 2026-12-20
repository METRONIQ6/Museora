$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$env:Path = "C:\msys64\ucrt64\bin;$env:Path"
$env:MUSEORA_PORT = if ($env:MUSEORA_PORT) { $env:MUSEORA_PORT } else { "8080" }
$env:MUSEORA_DB_PATH = Join-Path $Root "database\museora.db"

$Exe = Join-Path $Root "backend\build\museora_server.exe"
if (-not (Test-Path $Exe)) {
    throw "Backend binary not found at $Exe. Run scripts\setup_and_build.ps1 first."
}
Write-Host "Starting Museora C++ REST API Server on port $env:MUSEORA_PORT..." -ForegroundColor Cyan
Set-Location $Root
& $Exe
