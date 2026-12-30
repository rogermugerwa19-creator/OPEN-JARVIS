# Midcrush Jarvis

Midcrush Jarvis is the desktop edition of OpenJarvis, configured to use Google Gemini as its AI engine. It reuses the existing OpenJarvis Tauri desktop interface and chat experience. No Ollama installation or local model download is needed for Gemini.

## Windows 11 desktop setup

Requirements:
- Python 3.11–3.13
- Git
- uv
- Node.js 22.22 or newer (npm 11.19 or newer)
- Rust stable toolchain
- Microsoft C++ Build Tools with the Desktop development with C++ workload
- Microsoft Edge WebView2 Runtime

1. Clone this repository and open its folder in PowerShell.
2. Install the Python backend dependencies:
   ```powershell
   uv sync --extra desktop --extra inference-cloud --extra inference-google --group desktop-native --inexact
   ```
3. Open the desktop frontend:
   ```powershell
   cd frontend
   npm install
   npm run tauri dev
   ```
4. When Midcrush Jarvis opens, choose **Google Gemini Cloud**.
5. Paste your Gemini API key into the password field and choose **Save key and connect**.
6. Wait for the backend to connect, then start chatting.

The desktop app stores your Gemini API key in Windows secure credential storage. Do not commit or share your API key.

## Command-line use (optional)

The CLI remains available from the repository root:

```powershell
uv run jarvis ask "Hello"
```

For CLI use, configure your Gemini key through your own secure environment setup. The desktop app does not require you to paste the key into PowerShell.
