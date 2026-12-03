# CampusLoop architecture

## System boundaries

- **Browser:** HTML/CSS/JavaScript interface. Uses Supabase Auth and the publishable key only. It never contains Gemini or Supabase secret credentials.
- **Supabase:** PostgreSQL source of truth, user authentication and private object storage.
- **n8n:** Orchestrates report analysis, duplicate review, dispatch, monitoring, evidence assessment and analytics.
- **Gemini:** Produces structured analysis from report text and optional images. Its output is untrusted and must be validated before use.

## Multi-campus architecture

CampusLoop is designed as a shared-schema, multi-tenant application.

- `campuses` is the tenant registry.
- Every campus-owned domain row carries a required `campus_id`.
- Campus-scoped uniqueness allows different institutions to reuse department names and building labels.
- Composite foreign keys pair record IDs with `campus_id`, preventing cross-campus relationships at the database level.
- Authorization must derive a user's campus from a trusted profile/membership record. A browser-supplied campus ID is input, not proof of membership.
- All RLS policies and backend workflows must enforce both role permissions and campus boundaries.

The first demo tenant is the fictional **Northstar University (Demo)**. The initial product experience will focus on this one campus while the data model supports additional campuses.

## Core domain distinction

A **report** is one student's submission. An **incident** represents the underlying campus problem. Multiple reports can link to one incident through `incident_reports`. A **work order** is an actionable task assigned to an authorized department/staff member to resolve an incident.

## Main lifecycle

Student report → input validation → AI analysis → duplicate candidate matching → link to an existing incident or create a new incident → create/assign work order → staff progress updates → evidence submission → verification → resolve or reopen.

## Human oversight

Safety-sensitive reports, low-confidence analysis, uncertain duplicate matches and exceptional actions require human review. AI evidence assessment is a relevance check, not proof of physical repair. The platform must never autonomously authorize hazardous work.

## Planned database domains

- Tenant registry: `campuses`
- Identity and organization: `profiles`, `departments`, `buildings`, `staff`
- Reporting and incident intelligence: `reports`, `incidents`, `incident_reports`
- Execution and accountability: `work_orders`, `evidence`, `status_history`, `approvals`, `notifications`

## Security principles

1. Supabase Auth identifies the caller; never trust a client-supplied reporter or staff identity.
2. Derive campus membership and role from trusted profile records; never authorize using user-editable user metadata.
3. Enforce tenant isolation in both RLS and composite database relationships; a tenant ID supplied by the client is not authorization.
4. Enable RLS on every exposed table and grant only required table privileges.
5. Keep service-role/secret keys and Gemini credentials on trusted server-side systems.
6. Keep uploaded report and evidence files in private Storage buckets with scoped policies and short-lived signed URLs.
7. Validate all AI output against a schema and enforce business rules in application/database logic.
8. Record consequential state changes in an audit/history table.

## Initial delivery sequence

1. Multi-campus database foundation
2. Tenant-aware RLS and authorization tests
3. Seed fictional demo departments/buildings/staff
4. Supabase Auth and private Storage
5. n8n incident intelligence workflow
6. Duplicate matching, dispatch and notifications
7. Student, staff and admin interfaces
8. Verification, analytics and failure testing
