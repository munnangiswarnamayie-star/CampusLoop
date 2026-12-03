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
- The `campuses` table is the tenant registry. A fictional demo tenant, **Northstar University (Demo)**, exists with slug `northstar-demo` and timezone `Asia/Kolkata`.
- `campus_id` is required on all 12 application/domain tables.
- Campus-scoped uniqueness allows different institutions to reuse department names and building labels.
- Composite unique keys and foreign keys include `(id, campus_id)`, preventing cross-campus relationships.
- A campus ID supplied by the browser is not proof of membership. Trusted membership must determine the campus context.
- Demo records are fictional; do not use real student identities, contact information, complaints or photos.

## Authentication foundation

- Supabase Auth is the identity provider; `public.profiles.id` references `auth.users.id`.
- The `on_auth_user_created` trigger calls `private.handle_new_auth_user()` to provision a profile on signup.
- New self-registered users are assigned the `student` role and the active `northstar-demo` campus server-side.
- The signup trigger uses user metadata only for a display name. It ignores user-supplied role, department and campus fields.
- The trigger function is in the non-exposed `private` schema, uses an empty search path, and has execution privileges revoked from browser roles.
- This is email-based signup provisioning only. OAuth provider configuration, login UI, password reset, and live end-to-end signup testing remain to be completed.
- Staff and admin accounts must be provisioned through a trusted administrative process; public signup cannot assign privileged roles.

## Important modelling rules

- A report is not the same as an incident. Multiple reports can point to one incident through `incident_reports`.
- Work orders are execution tasks linked to incidents.
- `profiles.role` is trusted authorization data; never derive it from user-editable Auth metadata.
- `reports.image_paths` stores private Storage object paths, not public image URLs.
- AI JSON fields are data and must be validated before workflows act on them.
- Backend workflows must derive tenant context from verified identity/membership.

## Initial access posture

RLS is enabled on all 13 public tables. Direct `anon` and `authenticated` table privileges remain revoked. This intentionally blocks browser table access until least-privilege policies and grants are designed and tested.

The security advisor currently reports the informational `rls_enabled_no_policy` finding for 13 tables. Do not silence it with broad `USING (true)` policies. Role-aware and tenant-aware RLS policies plus authorization tests are still required.

## Current data status

- One fictional campus exists: Northstar University (Demo).
- The organization seed contains 8 fictional departments and 14 fictional buildings.
- No user profiles, staff members, reports, incidents or work orders have been seeded.
- `supabase/seed.sql` is repeatable and uses campus-scoped upserts.

## Still to implement

- Role-aware, tenant-aware RLS policies and SQL authorization tests
- Staff/admin provisioning process
- Private Storage bucket and object policies
- Fictional staff/demo users
- Updated-at triggers and controlled status-transition/audit logic
- Frontend signup/login and end-to-end auth tests

This document distinguishes deployed database features from planned work.
