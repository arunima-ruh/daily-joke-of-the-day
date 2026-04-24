# Skills

## joke-fetcher (custom)

**Purpose:** Fetches a random joke from the Official Joke API.

**API:** `GET https://official-joke-api.appspot.com/random_joke`
- Public endpoint, no authentication required
- Returns JSON: `{ "setup": "...", "punchline": "...", "type": "...", "id": ... }`

**Output:** `/tmp/joke-fetcher_${RUN_ID}.json`
```json
{
  "setup": "Why don't scientists trust atoms?",
  "punchline": "Because they make up everything!",
  "joke": "Why don't scientists trust atoms? Because they make up everything!",
  "type": "general"
}
```

**Required binaries:** `curl`, `jq`

## joke-messenger (native tool)

**Purpose:** Delivers the formatted joke to chat via the native OpenClaw `message()` tool.

**Input:** Output file from `joke-fetcher`
**Delivery:** Native message — no external API key needed

## data-writer (bundled)

Bundled script at `scripts/data_writer.py`. Used for DB writes when needed.
This agent does NOT use data-writer (no persistence configured).

## github-action (bundled)

Bundled script at `scripts/github_action.py`. Used for syncing changes to GitHub.
Run `python3 scripts/github_action.py status` to see pending changes.
