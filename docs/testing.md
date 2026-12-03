# Test plan

## Database and authorization

- Anonymous users cannot read or mutate private application records.
- A student can create a report only for their authenticated identity.
- A student cannot read another student's private report or alter staff/admin roles.
- Staff can access only work orders they are authorized to handle.
- Staff cannot modify another department's work orders without explicit authorization.
- Admin-only actions reject non-admin callers.
- Every exposed table has RLS and least-privilege grants.

## Incident lifecycle

- Valid text-only report persists.
- Optional image upload failure does not erase a valid report.
- Malformed or low-confidence AI output is safely rejected or routed to review.
- Duplicate submissions are idempotent.
- Strong duplicate match links a report to the existing incident.
- Uncertain match is reviewed rather than silently merged.
- New incident creates one primary linked report.
- Work order state transitions follow the allowed lifecycle.
- Evidence is linked to the correct work order and uploader.
- Reporter rejection reopens or flags the incident according to policy.

## Resilience

- Gemini timeout or invalid JSON
- Supabase/network outage
- n8n webhook retry and duplicate delivery
- Notification delivery failure
- Missing or unsupported evidence
- Unauthorized role/object access
- Overdue work-order escalation

## Acceptance rule

Do not mark a feature complete until both its expected-success path and its authorization/failure paths have been exercised.