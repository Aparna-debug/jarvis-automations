
$ErrorActionPreference = "Stop"

function Write-Section {
    param([string]$Message)
    Write-Host "`n=== $Message ===" -ForegroundColor Cyan
}

function Test-CommandExists {
    param([string]$Name)
    return $null -ne (Get-Command $Name -ErrorAction SilentlyContinue)
}

Write-Section "Jarvis Setup"
Write-Host "This script prepares OpenJarvis with local Ollama inference." -ForegroundColor Gray

# 1. Check Git
Write-Section "Checking prerequisites"

if (-not (Test-CommandExists "git")) {
    throw "Git is missing. Install it from https://git-scm.com/download/win, reopen PowerShell, and rerun this script."
}

Write-Host "Git is available." -ForegroundColor Green

# 2. Install OpenJarvis if needed
if (-not (Test-CommandExists "jarvis")) {
    Write-Host "OpenJarvis CLI was not found." -ForegroundColor Yellow
    $confirm = Read-Host "Download and run the official OpenJarvis installer? (Y/N)"

    if ($confirm -notmatch '^[Yy]$') {
        Write-Host "Setup cancelled. Install OpenJarvis, then rerun this script."
        exit 0
    }

    $installerPath = Join-Path $env:TEMP "openjarvis-install.ps1"

    try {
        Write-Host "Downloading the official installer..." -ForegroundColor Cyan

        Invoke-WebRequest `
            -Uri "https://open-jarvis.github.io/OpenJarvis/install.ps1" `
            -OutFile $installerPath

        Write-Host "Downloaded installer. Review its source before running it:" -ForegroundColor Yellow
        Write-Host "https://open-jarvis.github.io/OpenJarvis/install.ps1"

        $runInstaller = Read-Host "Run this downloaded installer? (Y/N)"

        if ($runInstaller -notmatch '^[Yy]$') {
            Write-Host "Installer not run. File retained at: $installerPath" -ForegroundColor Yellow
            exit 0
        }

        & $installerPath
    }
    finally {
        if (Test-Path $installerPath) {
            Remove-Item $installerPath -Force -ErrorAction SilentlyContinue
        }
    }

    # Refresh PATH in the current session
    $machinePath = [Environment]::GetEnvironmentVariable("Path", "Machine")
    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $env:Path = "$machinePath;$userPath"

    if (-not (Test-CommandExists "jarvis")) {
        throw "OpenJarvis may have installed successfully, but the jarvis command is not available in this session. Open a new PowerShell window and rerun this script."
    }
}

Write-Host "OpenJarvis CLI is available." -ForegroundColor Green

# 3. Check Ollama
if (-not (Test-CommandExists "ollama")) {
    throw "Ollama is missing. Install it from https://ollama.com/download/windows, reopen PowerShell, and rerun this script."
}

Write-Host "Ollama command is available." -ForegroundColor Green

# 4. Check that Ollama responds
Write-Section "Checking Ollama"

$ollamaOutput = & ollama list 2>&1
if ($LASTEXITCODE -ne 0) {
    throw "Ollama did not respond successfully. Start the Ollama application and rerun this script. Details: $ollamaOutput"
}

# 5. Ensure the model is available
$modelName = "qwen3.5:2b"
$modelList = $ollamaOutput | Out-String

if ($modelList -notmatch "(?m)^$([regex]::Escape($modelName))\s") {
    Write-Host "Model $modelName is missing. Downloading it now..." -ForegroundColor Yellow
    & ollama pull $modelName

    if ($LASTEXITCODE -ne 0) {
        throw "Model download failed. Check your internet connection and Ollama, then rerun setup."
    }
} else {
    Write-Host "Model $modelName is already available." -ForegroundColor Green
}

# 6. Run OpenJarvis diagnostics
Write-Section "Running OpenJarvis diagnostics"

& jarvis doctor

if ($LASTEXITCODE -ne 0) {
    Write-Host "Diagnostics reported a non-zero exit code. Review the messages above." -ForegroundColor Yellow
}

# 7. Offer to launch voice mode
Write-Section "Setup checks finished"

Write-Host "To launch voice mode later, run:" -ForegroundColor Gray
Write-Host "powershell -ExecutionPolicy Bypass -File .\scripts\Start-JarvisVoice.ps1" -ForegroundColor White

$launch = Read-Host "Start Jarvis voice mode now? (Y/N)"

if ($launch -match '^[Yy]$') {
    & jarvis chat --engine ollama --voice
} else {
    Write-Host "Setup checks finished. You can launch voice mode whenever you're ready." -ForegroundColor Green
}
