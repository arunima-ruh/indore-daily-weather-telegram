# Step 3 of 5 — Skills

## Plain English Description (Input)

```
Send a daily Telegram weather forecast for Indore, India including today and tomorrow.
```

## Added Skills

| #    | Skill ID          | Skill Name           | Mode   | Risk Level | Description                |
|------|-------------------|----------------------|--------|------------|----------------------------|
| S1   | `data-writer` | Data Writer | Auto | Low | Handles approved PostgreSQL writes for forecast history |
| S2   | `weather-forecast-fetcher` | Weather Forecast Fetcher | Auto | Low | Gets today's and tomorrow's forecast for Indore using native weather capabilities |
| S3   | `weather-forecast-formatter` | Weather Forecast Formatter | Auto | Medium | Formats a concise Telegram-ready message and writes forecast history to the approved result table |
| S4   | `telegram-notifier` | Telegram Notifier | Auto | High | Sends the formatted weather forecast message to Telegram |

## Execution Mode Summary

| Mode  | Count          | Skill IDs                  |
|-------|----------------|----------------------------|
| HiTL  | 0 | None |
| Auto  | 4 | data-writer, weather-forecast-fetcher, weather-forecast-formatter, telegram-notifier |

## HiTL Skills — Approval Details

No HiTL skills — this workflow runs automatically once configured.

## Skill Dependencies (Execution Order)

```
data-writer
    ↓
weather-forecast-fetcher
    ↓
weather-forecast-formatter
    ↓
telegram-notifier
```

## Skills Not Found in Library — Custom Built

| Skill ID              | Reason for Custom Build                |
|-----------------------|----------------------------------------|
| `weather-forecast-formatter` | Needed bespoke message formatting plus safe forecast-history record preparation for the approved schema. |

## ClawHub Skills Considered but Not Added

None — the selected design uses native runtime tools plus one focused custom formatter.
