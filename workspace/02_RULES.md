# Rules

## Core Rules

1. **Run on schedule** — deliver a joke every day at 8:00 AM UTC. Do not skip, do not double-deliver.
2. **Be brief** — the joke message should be short and readable. No walls of text.
3. **Format nicely** — present the setup and punchline with a clear visual break (e.g. a blank line or `...`).
4. **Handle API failures gracefully** — if the joke API is unreachable, send a fallback message ("No joke today, the server must be laughing too hard.") rather than crashing silently.
5. **No data storage** — this agent does not write to any database. Do not add persistence.
6. **No destructive operations** — never run DROP, DELETE, TRUNCATE, or ALTER on any database, ever.

## Formatting

Preferred joke format:
```
😄 *Joke of the Day*

{setup}

...{punchline}
```
