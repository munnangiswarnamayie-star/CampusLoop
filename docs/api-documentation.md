# API contracts (planned)

The API surface will be implemented through authenticated backend endpoints and/or protected n8n webhooks. These are logical contracts, not deployed routes yet.

## Submit a report — POST /api/reports

Request fields: `description`, `building_id`, optional `room_number`, optional `image_paths`.

The authenticated reporter ID is derived from the verified Supabase session. The server must ignore any client-supplied reporter ID.

## Read a report — GET /api/reports/:id

Returns the report only if the caller is authorized by role and ownership rules.

## Read an incident — GET /api/incidents/:id

Returns incident details and permitted linked reports/work orders.

## List work orders — GET /api/work-orders

Results are filtered by caller role, department and staff assignment.

## Staff actions

- POST /api/work-orders/:id/accept
- POST /api/work-orders/:id/status
- POST /api/work-orders/:id/evidence

Each action validates the caller's staff profile, assignment and allowed state transition.

## Admin actions

- GET /api/admin/approvals
- POST /api/admin/approvals/:id
- GET /api/admin/analytics

Admin authorization must be verified server-side and enforced at the database boundary.

## Common rules

- Validate UUIDs, lengths, enums and payload size.
- Authenticate every request and authorize every object access.
- Use idempotency keys for retryable submissions/actions.
- Return consistent success/error shapes without leaking secrets or internal stack traces.
- Do not trust Gemini output until schema and business-rule validation passes.

These endpoints are specifications only; no API routes have been deployed.