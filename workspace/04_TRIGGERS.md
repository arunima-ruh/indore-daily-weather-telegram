# Step 4 of 5 — Triggers

## Active Triggers

### T1 — On User Message (Always On)

| Field       | Value                              |
|-------------|------------------------------------|
| **Type**    | Conversational                     |
| **Status**  | ✅ Always On                       |
| **Channel** | OpenClaw chat                      |

**Sample User Queries This Trigger Handles:**

- "Show me the latest forecast you sent."
- "What data do you store in the database?"
- "Run the forecast workflow manually."
- "Why didn't the Telegram message send today?"
- "Summarize today's and tomorrow's weather for Indore."

---

### T2 — Scheduled: Daily Indore Forecast

| Field           | Value                              |
|-----------------|------------------------------------|
| **Type**        | Scheduled                          |
| **Status**      | ✅ Active                          |
| **Frequency**   | Daily                              |
| **Time**        | 10:00 UTC                          |
| **Cron**        | `0 10 * * *`              |

**What It Does:**

- Fetches today's and tomorrow's forecast for Indore.
- Formats a concise Telegram message and prepares history records.
- Sends the message and persists forecast history when PostgreSQL is configured.

---

## Trigger Summary

| Trigger ID | Type       | Frequency             | Status |
|------------|------------|-----------------------|--------|
| T1         | User Msg   | Always on             | ✅     |
| T2         | Scheduled  | Daily at 10:00 UTC    | ✅     |
