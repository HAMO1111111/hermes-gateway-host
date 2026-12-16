# hermes-gateway-host

Runs the [Hermes Agent](https://hermesagent.com) Telegram gateway as a long-lived
web service on Render's free tier.

- `Dockerfile` builds from the official `nousresearch/hermes-agent` image and bakes
  in `config.yaml` (model + fallback + toolset choices; no secrets).
- The gateway's own HTTP API server (`API_SERVER_*` env vars) exposes `GET /health`,
  which is what the host's port check and the uptime pinger hit.
- All secrets (`GEMINI_API_KEY`, `GROQ_API_KEY`, `TELEGRAM_BOT_TOKEN`, ...) are set as
  environment variables in the host's dashboard. None are in this repository.

Health: `https://<service>.onrender.com/health`
