#!/usr/bin/env bash
# Auto-generated script for weather-forecast-formatter
# DO NOT MODIFY — this script is executed verbatim by the OpenClaw agent
set -euo pipefail

SKILL_ID="weather-forecast-formatter"
export SKILL_ID
PROJECT_ROOT="${PROJECT_ROOT:-$(cd "$(dirname "$0")/../../.." && pwd)}"
export PROJECT_ROOT

# ── Environment validation ────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/weather-forecast-fetcher_${RUN_ID}.json"
OUTPUT_FILE="/tmp/weather-forecast-formatter_${RUN_ID}.json"
export INPUT_FILE OUTPUT_FILE

# ── Input validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: input missing: ${INPUT_FILE}" >&2; exit 1; }

# ── Main logic ────────────────────────────────────────────────────────────────
# Body pre-authored by the Scripter agent. See .pipeline/skill-logic.json.
if [ -z "${PG_CONNECTION_STRING:-}" ]; then
  echo "PG_CONNECTION_STRING is not set; DB writes will be skipped by data_writer.py if invoked without a connection."
fi

python3 - "$INPUT_FILE" "$OUTPUT_FILE" <<'PY2'
import json
import sys
from datetime import datetime

inp, out = sys.argv[1], sys.argv[2]
with open(inp) as f:
    payload = json.load(f)

location = payload.get("location", "Indore, India")
generated_at = payload.get("generated_at") or datetime.utcnow().isoformat() + "Z"
forecast_days = payload.get("forecast_days", [])

if not isinstance(forecast_days, list):
    raise SystemExit("forecast_days must be a list")

records = []
message_lines = [f"🌤️ Weather update for {location}"]

for idx, day in enumerate(forecast_days[:2]):
    forecast_date = day.get("date", "")
    condition = day.get("condition_label") or "Weather update"
    min_temp = day.get("min_temp_c")
    max_temp = day.get("max_temp_c")
    summary_text = day.get("summary_text") or condition

    label = "Today" if idx == 0 else "Tomorrow"
    temp_bits = []
    if max_temp is not None:
        temp_bits.append(f"high {max_temp}°C")
    if min_temp is not None:
        temp_bits.append(f"low {min_temp}°C")
    temp_text = ", ".join(temp_bits) if temp_bits else "temps unavailable"

    message_lines.append(f"{label} ({forecast_date}): {condition} — {temp_text}. {summary_text}")

    records.append({
        "location_name": location,
        "forecast_date": forecast_date,
        "summary_text": summary_text,
        "min_temp_c": min_temp,
        "max_temp_c": max_temp,
        "condition_label": condition,
        "forecast_payload": {
            "source_generated_at": generated_at,
            "day": day
        }
    })

result = {
    "location": location,
    "generated_at": generated_at,
    "telegram_message": "\n".join(message_lines),
    "records": records
}

with open(out, "w") as f:
    json.dump(result, f)

print(f"Prepared {len(records)} forecast records and Telegram message")
PY2

python3 - "$OUTPUT_FILE" <<'PY2'
import json
import sys

with open(sys.argv[1]) as f:
    payload = json.load(f)

records = payload.get("records", [])
with open(sys.argv[1] + ".records.json", "w") as f:
    json.dump(records, f)
PY2

python3 "${PROJECT_ROOT}/scripts/data_writer.py" write   --table result_daily_forecasts   --conflict "location_name,forecast_date"   --run-id "${RUN_ID}"   --records "$(cat "$OUTPUT_FILE.records.json")"

# ── Output validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: output empty: ${OUTPUT_FILE}" >&2; exit 1; }

echo "OK: weather-forecast-formatter complete"
