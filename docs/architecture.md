# CampusLoop architecture

## System boundaries

- **Browser:** HTML/CSS/JavaScript interface. Uses Supabase Auth and the publishable key only. It never contains Gemini or Supabase secret credentials.
- **Supabase:** PostgreSQL source of truth, user authentication and private object storage.
- **n8n:** Orchestrates report analysis, duplicate review, dispatch, monitoring, evidence assessment and analytics.
- **Gemini:** Produces structured analysis from report text and optional images. Its output is untrusted and must be validated before use.

## Core domain distinction

A **report** is one student's submission. An **incident** represents the underlying campus problem. Multiple reports can link to one incident through `incident_reports`. A **work order** is an actionable task assigned to an authorized department/staff member to resolve an incident.

## Main lifecycle

Student report → input validation → AI analysis → duplicate candidate matching → link to an existing incident or create a new incident → create/assign work order → staff progress updates → evidence submission → verification → resolve or reopen.

## Human oversight

Safety-sensitive reports, low-confidence analysis, uncertain duplicate matches and exceptional actions require human review. AI evidence assessment is a relevance check, not proof of physical repair. The platform must never autonomously authorize hazardous work.

## Planned database domains

- Identity and organization: `profiles`, `departments`, `buildings`, `staff`
- Reporting and incident intelligence: `reports`, `incidents`, `incident_reports`
- Execution and accountability: `work_orders`, `evidence`, `status_history`, `approvals`, `notifications`

## Security principles

1. Supabase Auth identifies the caller; never trust a client-supplied reporter or staff identity.
2. Use trusted profile records for role checks; never authorize using user-editable user metadata.
3. Enable RLS on every exposed table and grant only required table privileges.
4. Keep service-role/secret keys and Gemini credentials on trusted server-side systems.
5. Keep uploaded report and evidence files in private Storage buckets with scoped policies and short-lived signed URLs.
6. Validate all AI output against a schema and enforce business rules in application/database logic.
7. Record consequential state changes in an audit/history table.

## Initial delivery sequence

1. Database schema and role model
2. RLS and authorization tests
3. Seed demo departments/buildings
4. Supabase Auth and private Storage
5. n8n incident intelligence workflow
6. Duplicate matching, dispatch and notifications
7. Student, staff and admin interfaces
8. Verification, analytics and failure testing