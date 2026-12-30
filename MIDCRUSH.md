# Midcrush Jarvis defaults

- Desktop app: existing OpenJarvis Tauri interface, branded Midcrush Jarvis
- AI provider: Google Gemini
- Inference engine: cloud
- Default model: gemini-2.5-flash
- Desktop API key entry: first-run Gemini setup screen
- Desktop key storage: operating-system secure credential store
- Required Python extra: inference-google
- No local model download or Ollama installation is required for Gemini.

The desktop setup offers Gemini Cloud and an optional OpenAI-compatible server. Ollama is not offered in the Midcrush first-run setup flow.

Keep API credentials outside the repository. Never commit API keys.
