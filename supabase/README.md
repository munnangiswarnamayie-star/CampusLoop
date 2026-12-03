# Supabase

This directory contains database documentation, seed data, migrations and access policies for CampusLoop.

## Current state

- The remote `campusloop-dev` project has the initial schema and multi-campus foundation.
- The fictional tenant `northstar-demo` is seeded with 8 departments and 14 buildings.
- `seed.sql` is an idempotent development seed script: it can be run repeatedly without creating duplicate department/building rows.
- The domain tables remain closed to direct `anon` and `authenticated` access until least-privilege RLS policies and grants are implemented and tested.

## Seed data

Run `seed.sql` against a database after the schema is present. It expects a campus with slug `northstar-demo`.

The data is fictional. Do not use real student identities, private contact information, complaints or photos in the demo seed.

## Security

All tables in exposed schemas must have appropriate Row Level Security (RLS) policies before client access is enabled. Never commit credentials, Supabase secret/service-role keys or Gemini API keys.
