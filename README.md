# 🌤️ Indore Daily Weather Telegram

A minimal OpenClaw agent that sends a daily Telegram weather forecast for **Indore, India** covering **today and tomorrow**.

**Schedule:** Daily at 10:00 UTC  
**Delivery:** Native OpenClaw `message` capability for Telegram  
**Forecast source:** Native OpenClaw weather/search tooling  
**Optional storage:** PostgreSQL forecast history via `scripts/data_writer.py`

---

## Quick Start

```bash
# Enter the generated agent directory
cd indore-daily-weather-telegram

# Configure environment
cp .env.example .env
# Then set TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID

# Optional: add PG_CONNECTION_STRING for forecast history

# Run the workflow test helper
./test-workflow.sh
```

## How It Works

1. **weather-forecast-fetcher** — gathers today's and tomorrow's weather for Indore using native weather/search capability.
2. **weather-forecast-formatter** — turns raw forecast data into a concise Telegram message and prepares database records.
3. **data-writer** — safely upserts forecast history when PostgreSQL is configured.
4. **telegram-notifier** — delivers the final message to the configured Telegram chat.

## Requirements

- OpenClaw runtime
- `TELEGRAM_BOT_TOKEN`
- `TELEGRAM_CHAT_ID`
- Optional `PG_CONNECTION_STRING` for persistence
- `python3`

## Data Stored

This agent writes to one approved result table when database access is configured:

- `result_daily_forecasts` — one row per forecast date for Indore, including summary text, temperatures, condition label, and structured payload.

## Files

```
indore-daily-weather-telegram/
├── openclaw.json
├── cron/
├── workflows/
├── skills/
├── scripts/
├── workspace/
│   ├── SOUL.md
│   ├── 01_IDENTITY.md
│   ├── 02_RULES.md
│   ├── 03_SKILLS.md
│   ├── 04_TRIGGERS.md
│   ├── 05_ACCESS.md
│   ├── 06_WORKFLOW.md
│   └── 07_REVIEW.md
└── README.md
```

## Operational Notes

- If Telegram credentials are missing, delivery will fail.
- If `PG_CONNECTION_STRING` is missing, forecast history is skipped but message delivery can still proceed.
- The workflow uses upsert semantics for idempotent forecast storage.
- Destructive SQL operations are intentionally blocked.
