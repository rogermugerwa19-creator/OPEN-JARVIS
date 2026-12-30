# Midcrush Jarvis one-command setup for Windows.
# Run from PowerShell:
# irm https://raw.githubusercontent.com/rogermugerwa19-creator/OPEN-JARVIS/main/install.ps1 | iex

$ErrorActionPreference = "Stop"
$repoUrl = "https://github.com/rogermugerwa19-creator/OPEN-JARVIS.git"
$installDir = Join-Path $env:USERPROFILE "OPEN-JARVIS"

function Require-Command([string]$Name, [string]$InstallHint) {
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        throw "$Name is missing. Install it first: $InstallHint"
    }
}

Write-Host "=== Midcrush Jarvis setup ===" -ForegroundColor Cyan
Require-Command "git" "winget install --id Git.Git -e"
Require-Command "uv" "https://docs.astral.sh/uv/getting-started/installation/"
Require-Command "node" "winget install OpenJS.NodeJS.LTS"
Require-Command "npm" "Install Node.js LTS, then reopen PowerShell."
Require-Command "cargo" "winget install --id Rustlang.Rustup -e"

$nodeVersion = node -p "process.versions.node"
$nodeMajor = [int]($nodeVersion.Split('.')[0])
if ($nodeMajor -lt 22) {
    throw "Node.js 22 or newer is required. Install the current Node.js LTS and reopen PowerShell."
}
$npmMajor = [int]((npm -v).Split('.')[0])
if ($npmMajor -lt 11) {
    throw "npm 11 or newer is required. Run: npm install -g npm@11.19.0"
}

if (Test-Path (Join-Path $installDir ".git")) {
    Write-Host "Updating existing checkout..." -ForegroundColor Yellow
    git -C $installDir pull --ff-only origin main
} elseif (Test-Path $installDir) {
    throw "The folder $installDir exists but is not a Git checkout. Rename or remove it, then run this setup again."
} else {
    Write-Host "Downloading Midcrush Jarvis..." -ForegroundColor Yellow
    git clone $repoUrl $installDir
}

Write-Host "Installing Python/API dependencies (this can take several minutes)..." -ForegroundColor Yellow
Push-Location $installDir
try {
    uv sync --extra desktop --extra inference-cloud --extra inference-google --group desktop-native --inexact
    if ($LASTEXITCODE -ne 0) { throw "Python dependency setup failed (uv sync exit code $LASTEXITCODE)." }

    Write-Host "Installing frontend dependencies..." -ForegroundColor Yellow
    Push-Location (Join-Path $installDir "frontend")
    try {
        npm ci
        if ($LASTEXITCODE -ne 0) { throw "Frontend dependency setup failed (npm ci exit code $LASTEXITCODE)." }

        Write-Host "Launching Midcrush Jarvis (development mode; no installer EXE is created)..." -ForegroundColor Green
        npm run tauri -- dev
        if ($LASTEXITCODE -ne 0) { throw "Midcrush Jarvis exited with code $LASTEXITCODE." }
    } finally {
        Pop-Location
    }
} finally {
    Pop-Location
}
