---
name: joke-fetcher
version: 1.0.0
description: "Fetches a random joke from https://official-joke-api.appspot.com/random_joke via WebFetch and formats it as a message string."
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3, curl, jq]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Joke Fetcher

## I/O Contract

- **Input:** none
- **Output:** `/tmp/joke-fetcher_${RUN_ID}.json`

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
