# Midcrush Jarvis

Midcrush Jarvis is a Gemini-powered customization of [OpenJarvis](https://github.com/open-jarvis/OpenJarvis). The original OpenJarvis architecture and features are retained; Google Gemini is the configured AI provider. Ollama is not required.

## Windows 11 setup

Requirements: Python 3.11–3.13 and Git.

1. Install Git and Python 3.12.
2. Install uv: powershell command: irm https://astral.sh/uv/install.ps1 | iex
3. Clone this repository and enter its folder.
4. Install Gemini support: uv sync --extra inference-google
5. Set your Google AI Studio key in PowerShell: $env:GOOGLE_API_KEY="YOUR_KEY"
6. Initialize Jarvis: uv run jarvis init

Keep your API key private. Never commit it.

Upstream documentation: https://open-jarvis.github.io/OpenJarvis/
