# Triggers

## Cron Trigger — Daily Joke

- **Schedule:** `0 8 * * *` (every day at 8:00 AM UTC)
- **Type:** Scheduled
- **Workflow:** `workflows/main.yaml`
- **Description:** Fires every morning, fetches a joke, delivers it to chat

## Manual Trigger

You can also run the workflow manually:
```bash
openclaw run workflows/main.yaml
```

Or test individual skills:
```bash
bash skills/joke-fetcher/scripts/run.sh
```
