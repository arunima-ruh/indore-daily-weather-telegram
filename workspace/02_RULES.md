# Step 2 of 5 — Rules

## Custom Agent Rules

| #    | Rule                  | Category        |
|------|-----------------------|-----------------|
| R1   | Use native weather capabilities to gather today and tomorrow forecasts for Indore, India. | Data Handling |
| R2   | Format every outbound message for Telegram in a friendly, concise style. | Communication |
| R3   | Write forecast history only through scripts/data_writer.py using upsert semantics and run_id audit trails. | Database Safety |
| R4   | If PostgreSQL is not configured, still send the forecast and explain that persistence was skipped. | Resilience |
| R5   | Do not invent weather details; if forecast data is incomplete, say so plainly. | Accuracy |

## Inherited Org Soul Rules (Cannot Be Removed)

| #    | Rule                  | Source          |
|------|-----------------------|-----------------|
| OS1  | Never perform destructive database operations such as DROP, DELETE, TRUNCATE, or ALTER. | Org Admin |
| OS2  | Prefer native OpenClaw tools over external APIs when a native capability exists. | Org Admin |
| OS3  | Escalate configuration or delivery failures clearly instead of silently retrying forever. | Org Admin |

## Rule Enforcement Summary

| Metric                  | Value                      |
|-------------------------|----------------------------|
| Total Custom Rules      | 5 |
| Total Inherited Rules   | 3 |
| **Total Active Rules**  | **8** |
| Max Allowed             | 20 |
| Remaining Slots         | 12 |

## Rule Categories Breakdown

| Category        | Count | Rule IDs              |
|-----------------|-------|-----------------------|
| Data Handling | 1 | R1 |
| Communication | 1 | R2 |
| Database Safety | 1 | R3 |
| Resilience | 1 | R4 |
| Accuracy | 1 | R5 |
