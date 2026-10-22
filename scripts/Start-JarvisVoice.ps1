$ErrorActionPreference = "Stop"

if (-not (Get-Command jarvis -ErrorAction SilentlyContinue)) {
    Write-Host "Jarvis command not found. Open a new PowerShell window and try again." -ForegroundColor Red
    exit 1
}

Write-Host "Starting Jarvis Voice Mode with local Ollama..." -ForegroundColor Cyan
jarvis chat --engine ollama --voice
