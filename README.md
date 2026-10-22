# My Jarvis Automations

A personal project for installing, running, and extending [OpenJarvis](https://github.com/open-jarvis/OpenJarvis) with local AI inference through Ollama.

The goal is to make it easier to set up Jarvis, launch voice chat, and build custom automations that can be maintained and shared through GitHub.

## Features

- Automated setup checks for OpenJarvis and Ollama.
- Local AI inference using Ollama.
- Support for the `qwen3.5:2b` model.
- A PowerShell launcher for Jarvis voice mode.
- A place to develop custom workflows, scripts, and documentation.

## Project structure

```text
jarvis-automations/
├── docs/
│   └── windows-setup.md
├── scripts/
│   ├── Setup-Jarvis.ps1
│   └── Start-JarvisVoice.ps1
├── workflows/
├── .gitignore
└── README.md
```

## Requirements

This setup currently targets Windows 11 and PowerShell.

Before running the project, install:

- **Git:** https://git-scm.com/download/win
- **Ollama:** https://ollama.com/download/windows
- **OpenJarvis:** https://open-jarvis.github.io/OpenJarvis/getting-started/windows-native/

The setup script can check for the `qwen3.5:2b` model and download it if it is missing. The model download requires an internet connection and sufficient disk space.

## Getting started

### 1. Clone the repository

Open PowerShell and run:

```powershell
git clone https://github.com/Aparna-debug/jarvis-automations.git
cd jarvis-automations
```

### 2. Run the setup script

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Setup-Jarvis.ps1
```

The script checks the required commands, checks Ollama and the model, runs OpenJarvis diagnostics, and offers to launch voice mode.

If a prerequisite is missing, follow the installation instructions shown by the script and run it again.

### 3. Launch voice mode later

After setup, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\Start-JarvisVoice.ps1
```

You can also launch the chat directly:

```powershell
jarvis chat --engine ollama --voice
```

To exit the chat, enter `/quit` or `/exit`.

## Troubleshooting

- **`jarvis` is not recognized:** complete the OpenJarvis installation, open a new PowerShell window, and retry.
- **Ollama is not responding:** start the Ollama application and run `ollama list`.
- **The model is missing:** run `ollama pull qwen3.5:2b`.
- **Voice mode fails:** review the OpenJarvis diagnostic output and check that the required audio components are available.

## Documentation

See [`docs/windows-setup.md`](docs/windows-setup.md) for the recorded installation environment, verification commands, and setup notes.

## Security

- Never commit API keys, passwords, access tokens, or private credentials.
- Keep local configuration, `.env` files, virtual environments, and downloaded model weights out of Git.
- Review changes with `git status` and `git diff` before committing.
- Review downloaded installer scripts before executing them.

## Development workflow

After changing scripts or workflows:

```powershell
git status
git diff
git add <files-to-commit>
git commit -m "Describe your change"
git push origin main
```

## Current status

The setup and voice-launch scripts have been exercised on the maintainer's existing Windows environment. A clean installation on a separate Windows computer has not yet been verified.
