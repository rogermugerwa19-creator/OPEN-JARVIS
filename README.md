# Midcrush Jarvis

Midcrush Jarvis is a Gemini-powered customization of OpenJarvis. It uses Google Gemini through the Cloud inference engine. No local model server or model download is required.

## Windows 11 setup

Requirements: Python 3.11–3.13 and Git.

1. Install Git and Python 3.12.
2. Install uv in PowerShell: irm https://astral.sh/uv/install.ps1 | iex
3. Clone this repository and open its folder in PowerShell.
4. Install Gemini support: uv sync --extra inference-google
5. Set your key: $env:GOOGLE_API_KEY = YOUR_GEMINI_API_KEY
6. Initialize: uv run jarvis init --engine cloud --no-download
7. Test: uv run jarvis ask Hello

Keep your API key private. Never commit it.
