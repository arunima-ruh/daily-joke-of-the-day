#!/usr/bin/env bash
# Auto-generated script for joke-fetcher
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="joke-fetcher"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
OUTPUT_FILE="/tmp/joke-fetcher_${RUN_ID}.json"
export OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
# no input required

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
# Fetch a random joke from the Official Joke API (public, no auth)
HTTP_STATUS=$(curl -sS -o /tmp/${SKILL_ID}_raw_${RUN_ID}.json -w "%{http_code}" \
  -X GET "https://official-joke-api.appspot.com/random_joke" \
  -H "Accept: application/json")

if [ "$HTTP_STATUS" != "200" ]; then
  echo "ERROR: Official Joke API returned HTTP $HTTP_STATUS"
  cat /tmp/${SKILL_ID}_raw_${RUN_ID}.json
  exit 1
fi

# Extract setup and punchline, compose formatted joke string
jq '{
  "setup": .setup,
  "punchline": .punchline,
  "joke": (.setup + " " + .punchline),
  "type": .type
}' /tmp/${SKILL_ID}_raw_${RUN_ID}.json > "$OUTPUT_FILE"

SETUP=$(jq -r '.setup' "$OUTPUT_FILE")
PUNCHLINE=$(jq -r '.punchline' "$OUTPUT_FILE")
echo "Fetched joke: ${SETUP}"
echo "Punchline: ${PUNCHLINE}"

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: joke-fetcher complete"
