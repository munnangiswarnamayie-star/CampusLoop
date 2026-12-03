# Initial database schema

The first database migration has been applied to the `campusloop-dev` Supabase project.

## Tables

| Table | Purpose |
|---|---|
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

## Important modelling rules

- A report is not the same as an incident. Multiple reports can point to one incident through `incident_reports`.
- Work orders are execution tasks linked to incidents.
- `profiles.role` is a trusted application field. It must only be changed by an authorized administrative process; never derive authorization from user-editable Auth metadata.
- `reports.image_paths` is a JSON array of private Storage object paths, not public image URLs.
- AI JSON fields are stored as data and must be validated before any workflow acts on them.

## Initial access posture

RLS is enabled on all 12 tables. Direct `anon` and `authenticated` table privileges have been revoked for now. `service_role` retains backend access. This is a deliberately closed starting point: browser access remains blocked until role-specific policies and grants are designed and tested.

The Supabase security advisor currently reports the expected informational finding that RLS is enabled but policies are absent on these 12 tables. Do not remove this lock-down by adding broad `USING (true)` policies. The next database milestone is to define and test least-privilege policies for students, staff and administrators.

## Still to implement

- Profile provisioning on Auth signup and trusted role assignment
- Role-aware RLS policies and SQL authorization tests
- Private Storage bucket and object policies
- Seed data using the actual campus department/building names
- Updated-at triggers and controlled status-transition/audit logic

This document describes the initial schema only; it does not claim the remaining items are deployed.