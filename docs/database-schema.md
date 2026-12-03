# CampusLoop database schema

The initial schema and the multi-campus foundation have been applied to the `campusloop-dev` Supabase project.

## Tables

| Table | Purpose |
|---|---|
| `campuses` | Tenant registry; stores campus name, unique slug, timezone and active status |
| `profiles` | Application profile and trusted application role for an Auth user |
| `departments` | Campus service departments |
| `buildings` | Campus buildings and location identifiers |
| `staff` | Staff membership, department and workload |
| `reports` | Individual student submissions |
| `incidents` | Underlying campus problems that may have multiple reports |
| `incident_reports` | Junction linking reports to incidents; each report can link to one incident |
| `work_orders` | Actionable tasks for a department and optional assigned staff member |
| `evidence` | Files/notes submitted against work orders |
| `status_history` | Work-order status audit trail |
| `approvals` | Human decisions for actions requiring review |
| `notifications` | In-app/email notification records |

## Multi-campus model

- CampusLoop uses a shared PostgreSQL schema with a `campus_id` tenant key on every campus-owned table.
- The `campuses` table is the tenant registry. A fictional demo tenant, **Northstar University (Demo)**, has been created with slug `northstar-demo` and timezone `Asia/Kolkata`.
- `campus_id` is required on all 12 application/domain tables. Each campus-owned row belongs to exactly one campus.
- Campus-scoped uniqueness is used for department names and building names/codes. The same department or building label can therefore exist at different campuses.
- Composite unique keys and foreign keys include `(id, campus_id)`. They prevent records from referencing a related profile, department, building, incident, work order or staff member belonging to another campus.
- A campus is not selected from an untrusted form field and treated as authorization. The authenticated user's trusted profile/tenant membership must determine the campus context in application logic and RLS.
- The demo campus is fictional. Do not insert real student names, phone numbers, complaints or photographs into the demo dataset.

## Important modelling rules

- A report is not the same as an incident. Multiple reports can point to one incident through `incident_reports`.
- Work orders are execution tasks linked to incidents.
- `profiles.role` is a trusted application field. It must only be changed by an authorized administrative process; never derive authorization from user-editable Auth metadata.
- `reports.image_paths` is a JSON array of private Storage object paths, not public image URLs.
- AI JSON fields are stored as data and must be validated before any workflow acts on them.
- The tenant key must be included in backend queries and workflow payloads, but its value must be derived from verified identity/membership rather than blindly trusted from the browser.

## Initial access posture

RLS is enabled on all 13 tables. Direct `anon` and `authenticated` table privileges remain revoked for now. `service_role` retains backend access. This is a deliberately closed starting point: browser access remains blocked until role-specific policies and grants are designed and tested.

The Supabase security advisor may report the informational finding that RLS is enabled but policies are absent. Do not remove this lock-down by adding broad `USING (true)` policies. The next database milestone is to define and test least-privilege policies for students, staff and administrators, including tenant isolation.

## Current data status

- One fictional campus record exists: Northstar University (Demo).
- The organization seed contains 8 fictional departments and 14 fictional buildings for Northstar University (Demo).
- The remaining domain tables have no user profiles, staff members, reports, incidents or work orders yet.
- The repeatable seed script is stored at `supabase/seed.sql` and uses campus-scoped upserts.

## Still to implement

- Profile provisioning on Auth signup and trusted campus/role assignment
- Role-aware, tenant-aware RLS policies and SQL authorization tests
- Private Storage bucket and object policies scoped to campus and uploader/role
- Seed fictional staff/demo users
- Updated-at triggers and controlled status-transition/audit logic

This document describes the deployed database foundation only; it does not claim the remaining items are implemented.
