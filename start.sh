#!/bin/sh
# Materialise the gateway's env file from the host's environment variables,
# then hand off to the image's own s6 entrypoint (unchanged supervision).
set -eu
umask 077
{
  printf 'TELEGRAM_BOT_TOKEN=%s\n'      "${TELEGRAM_BOT_TOKEN:-}"
  printf 'TELEGRAM_ALLOWED_USERS=%s\n'  "${TELEGRAM_ALLOWED_USERS:-}"
  printf 'GEMINI_API_KEY=%s\n'          "${GEMINI_API_KEY:-}"
  printf 'GOOGLE_API_KEY=%s\n'          "${GOOGLE_API_KEY:-}"
  printf 'GROQ_API_KEY=%s\n'            "${GROQ_API_KEY:-}"
  printf 'API_SERVER_ENABLED=%s\n'      "${API_SERVER_ENABLED:-true}"
  printf 'API_SERVER_HOST=%s\n'         "${API_SERVER_HOST:-0.0.0.0}"
  printf 'API_SERVER_PORT=%s\n'         "${API_SERVER_PORT:-10000}"
  printf 'API_SERVER_KEY=%s\n'          "${API_SERVER_KEY:-}"
  printf 'HERMES_STREAM_STALE_TIMEOUT=%s\n' "${HERMES_STREAM_STALE_TIMEOUT:-20}"
} > /opt/data/.env
chown 10000:10000 /opt/data/.env 2>/dev/null || true
chmod 600 /opt/data/.env 2>/dev/null || true
exec /opt/hermes/docker/entrypoint-dispatch.sh gateway run
