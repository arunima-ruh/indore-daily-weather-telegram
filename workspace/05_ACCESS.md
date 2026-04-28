# Step 5 of 5 — Access

## User Access

| Field              | Value                          |
|--------------------|--------------------------------|
| **Access Type**    | Single-team operational access |

### Authorized Teams

| Team               | Access Level | Members (approx) |
|--------------------|-------------|-------------------|
| Personal daily use | Operator | 1 |

### Restricted From

| Team / Role          | Reason                          |
|----------------------|---------------------------------|
| Unapproved external users | Personal daily automation only |
| Database administrators requesting destructive actions | Destructive operations are blocked by policy |

---

## HiTL Approvers

No HiTL approvals are required for the current workflow.

### Approval Thresholds

Not applicable — no amount-based approvals exist in this system.

### Approval SLA

| Priority   | Max Response Time     |
|------------|-----------------------|
| Normal     | Not applicable |
| High       | Not applicable |
| Critical   | Not applicable |

If approver does not respond within SLA → auto-escalate to fallback approver.

---

## Model Configuration

| Field                | Value                          |
|----------------------|--------------------------------|
| **Primary Model**    | openai-codex/gpt-5.4 |
| **Fallback Model**   | Not configured |
| **Reason**           | Default factory model is sufficient for lightweight weather formatting and operational guidance. |

### Model Routing (if Auto mode were selected)

| Task Type                        | Recommended Model  |
|----------------------------------|--------------------|
| Forecast summarization           | openai-codex/gpt-5.4 |
| Operational troubleshooting      | openai-codex/gpt-5.4 |

---

## Token Budget

| Field                  | Value                  |
|------------------------|------------------------|
| **Monthly Budget**     | TBD |
| **Alert Threshold**    | 80% of budget |
| **Auto-Pause on Limit**| No |

---

## Security & Permissions

| Permission                         | Allowed    |
|------------------------------------|------------|
| Read forecast source data via native tools | ✅ |
| Send outbound Telegram notifications | ✅ |
| Write forecast history through data_writer.py | ✅ |
