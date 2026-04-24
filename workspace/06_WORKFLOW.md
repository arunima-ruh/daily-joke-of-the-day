# Workflow

## Main Workflow: `workflows/main.yaml`

Triggered daily at 8:00 AM UTC.

```
[cron: 0 8 * * *]
        │
        ▼
┌─────────────────┐
│  joke-fetcher   │  → calls Official Joke API, writes /tmp/joke-fetcher_${RUN_ID}.json
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ joke-messenger  │  → reads joke JSON, formats message, sends via message() native tool
└─────────────────┘
```

## Step Details

### Step 1: joke-fetcher
- Calls `GET https://official-joke-api.appspot.com/random_joke`
- Extracts `setup`, `punchline`, and `type` from the JSON response
- Writes formatted output to `/tmp/joke-fetcher_${RUN_ID}.json`
- Exit code 0 = success; non-zero = API failure (logged)

### Step 2: joke-messenger
- Reads the output file from step 1
- Formats the joke as:
  ```
  😄 *Joke of the Day*
  
  {setup}
  
  ...{punchline}
  ```
- Sends the message via the native `message()` tool
- The message arrives in your configured chat channel(s)

## Error Handling

If the joke API returns a non-200 status:
- `joke-fetcher` exits with code 1
- The workflow halts; `joke-messenger` is not called
- A fallback message can be added to `02_RULES.md` if desired
