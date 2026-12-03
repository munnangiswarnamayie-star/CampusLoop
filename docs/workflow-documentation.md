# n8n workflow plan

The following are planned workflows, not yet imported or active.

1. **Incident Intelligence:** receive validated report → fetch permitted image → call Gemini → parse and validate structured JSON → persist analysis → hand off to duplicate matching.
2. **Duplicate Detection:** retrieve open candidates → filter by campus/building/location → compare structured fields and similarity → link a strong match, send an uncertain match for review, or create a new incident.
3. **Autonomous Dispatch:** select department → validate routing → rank eligible staff using deterministic workload/availability rules → request human approval when needed → create work order → queue notification.
4. **Resolution Monitoring:** scheduled scan → identify due/overdue work orders → send deduplicated reminders → escalate according to policy → log each action.
5. **Evidence and Verification:** authorize evidence submitter → store private evidence → assess relevance with Gemini → request more evidence or reporter confirmation → resolve/reopen based on explicit policy.
6. **Campus Intelligence:** aggregate verified database records → calculate metrics deterministically → optionally generate a concise natural-language explanation with Gemini.

Use credentials stored in n8n's credential manager or secure environment variables. Never export live secrets into committed workflow JSON. Make workflows retry-safe and log failures.