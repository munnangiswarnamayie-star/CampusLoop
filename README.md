# CampusLoop

**AI-powered campus incident understanding and resolution platform.**

CampusLoop turns campus issue reports into trackable incidents and work orders. It helps students report problems, authorized staff resolve them, and administrators monitor progress.

## Core workflow

1. A student submits a campus issue, optionally with a photo.
2. Gemini extracts structured incident information.
3. CampusLoop checks for related open incidents to reduce duplicate work.
4. A work order is routed to the appropriate department.
5. Authorized staff update progress and submit completion evidence.
6. The system requests verification and records the outcome.
7. Administrators view operational trends and recurring hotspots.

AI suggestions are validated by application rules. Safety-sensitive and uncertain cases require human review; the system does not authorize hazardous physical work.

## Planned stack

- Frontend: HTML, CSS, JavaScript
- Automation: n8n
- AI: Google Gemini API
- Database, authentication and file storage: Supabase
- Version control: GitHub

## Repository layout

- frontend/ — student, staff and admin interfaces
- backend/ — API contracts and supporting scripts
- n8n/ — exported automation workflows
- supabase/ — database migrations, seed data and policies
- docs/ — architecture, workflow, API and testing documentation

## Development status

This repository is being initialized. Database schema, authentication, workflows and user interfaces will be added incrementally and verified before being treated as complete.

## Security

- Never commit API keys, passwords, access tokens, service-role keys or private incident images.
- Keep Gemini credentials and Supabase secret/service-role keys on trusted server-side systems.
- Enforce authorization in the backend and database with Supabase Row Level Security (RLS).
- Treat AI output as untrusted input and validate it before database writes or workflow actions.

See .env.example for the names of local configuration variables.