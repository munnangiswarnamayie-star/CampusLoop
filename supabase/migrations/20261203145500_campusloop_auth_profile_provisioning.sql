-- CampusLoop Auth profile provisioning
-- New self-registered accounts are always students in the initial demo campus.
-- Never accept role, department_id or campus_id from user-editable Auth metadata.

create schema if not exists private;

revoke all on schema private from public;
revoke all on schema private from anon, authenticated;

create or replace function private.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_campus_id uuid;
  v_full_name text;
begin
  if new.email is null then
    raise exception 'CampusLoop currently supports email-based sign-up only';
  end if;

  select c.id
    into v_campus_id
  from public.campuses as c
  where c.slug = 'northstar-demo'
    and c.is_active = true;

  if v_campus_id is null then
    raise exception 'CampusLoop demo campus is not configured or active';
  end if;

  v_full_name := nullif(btrim(new.raw_user_meta_data ->> 'full_name'), '');

  if v_full_name is null then
    v_full_name := split_part(new.email, '@', 1);
  end if;

  insert into public.profiles (
    id,
    full_name,
    email,
    role,
    campus_id
  )
  values (
    new.id,
    v_full_name,
    new.email,
    'student',
    v_campus_id
  );

  return new;
end;
$$;

revoke all on function private.handle_new_auth_user() from public;
revoke all on function private.handle_new_auth_user() from anon, authenticated;

drop trigger if exists on_auth_user_created on auth.users;

create trigger on_auth_user_created
  after insert on auth.users
  for each row
  execute function private.handle_new_auth_user();

comment on function private.handle_new_auth_user() is
  'Creates a CampusLoop student profile in the configured demo campus. Role and campus are assigned server-side; user metadata is used only for display name.';
