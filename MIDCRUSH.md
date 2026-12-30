# Midcrush Jarvis defaults

- AI provider: Google Gemini
- Inference engine: cloud
- Default model: gemini-2.5-flash
- Required environment variable: GOOGLE_API_KEY
- Install extra: uv sync --extra inference-google
- No local model download or Ollama installation is required.

Ollama remains an optional upstream integration, but is not offered by the Midcrush setup flow.
Keep API credentials outside the repository.
