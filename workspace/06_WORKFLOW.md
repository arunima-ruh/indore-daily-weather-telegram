# Workflow — End-to-End Process Flow

## Complete Workflow

```
┌──────────────────────────────────────────────────────────────────────────┐
│                                                                          │
│   PHASE 1: Trigger & Forecast Retrieval                                  │
│                                                                          │
│   Cron trigger T2 fires at the scheduled time        ← [Trigger: T2]     │
│           ↓                                                              │
│   Fetch today's and tomorrow's Indore forecast       ← [Auto]           │
│           ↓                                                              │
│   Validate weather fields are present                ← [Auto]           │
│           ↓                                                              │
│   If data is missing → produce a partial but honest summary              │
│   If data is complete → continue to formatting                           │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 2: Format & Persist                                              │
│                                                                          │
│   Build concise Telegram message                    ← [Auto]            │
│           ↓                                                              │
│   Prepare forecast history records                  ← [Auto]            │
│           ↓                                                              │
│   If DB unavailable → skip persistence, continue delivery                │
│   If DB available → upsert records through data_writer.py                │
│                                                                          │
├──────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│   PHASE 3: Delivery & Reporting                                          │
│                                                                          │
│   Send final message to Telegram                     ← [Auto]           │
│           ↓                                                              │
│   Log success or clear failure reason                ← [Auto]           │
│                                                                          │
└──────────────────────────────────────────────────────────────────────────┘
```

## Exception Handling

| Exception                        | Agent Action                          | Escalation           |
|----------------------------------|---------------------------------------|----------------------|
| Weather data is incomplete       | Send a best-effort summary and mention missing fields clearly | Notify operator in run output |
| PostgreSQL connection is missing | Skip persistence and continue message delivery | Notify operator in run output |
| Telegram delivery fails          | Preserve the formatted message and report the send failure | Escalate to developer/operator |
| Native tool lookup fails         | Stop the run with a clear error summary | Escalate to developer/operator |
