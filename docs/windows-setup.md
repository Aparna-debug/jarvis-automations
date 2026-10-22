# OpenJarvis Windows Setup History

## Environment
- Windows 11
- Python 3.13.2
- uv 0.13.5
- Visual Studio Build Tools 2022 with Desktop C++
- Rust stable and Rust 1.89
- Ollama 0.40.8
- Local model: qwen3.5:2b

## OpenJarvis Installation
- Source: %LOCALAPPDATA%\OpenJarvis\src
- Configuration: %USERPROFILE%\.openjarvis\config.toml (keep private; do not commit)
- Official installer: https://open-jarvis.github.io/OpenJarvis/install.ps1

## Verified Commands
- jarvis doctor
- jarvis ask --engine ollama 'Hello! Introduce yourself in one sentence.'
- jarvis chat --engine ollama --voice
- Type /quit or /exit to leave voice chat

## Voice Launcher
- Script: scripts/Start-JarvisVoice.ps1
- Run from the repository: powershell -ExecutionPolicy Bypass -File .\scripts\Start-JarvisVoice.ps1

## GitHub
- Repository: https://github.com/Aparna-debug/jarvis-automations
- Branch: main

## Security
- Never commit API keys, passwords, tokens, local configuration, virtual environments, or downloaded model files.
- Review changes before committing or pushing.
