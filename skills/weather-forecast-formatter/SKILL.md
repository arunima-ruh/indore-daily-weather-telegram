---
name: weather-forecast-formatter
version: 1.0.0
description: "Formats a concise Telegram-ready message and writes forecast history to the approved result table"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID, RUN_ID]
    primaryEnv: PG_CONNECTION_STRING
---

# Weather Forecast Formatter

## I/O Contract

- **Input:** `/tmp/weather-forecast-fetcher_${RUN_ID}.json`
- **Output:** `/tmp/weather-forecast-formatter_${RUN_ID}.json`
- **DB Write:** `result_daily_forecasts` via `scripts/data_writer.py` (conflict: location_name,forecast_date)

## Execute

```bash
bash {baseDir}/scripts/run.sh
```
