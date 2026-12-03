-- CampusLoop demo seed data
-- Safe to rerun: uses campus-scoped unique keys and upserts.
-- All records below are fictional and belong to Northstar University (Demo).

begin;

with demo_campus as (
  select id
  from public.campuses
  where slug = 'northstar-demo'
    and is_active = true
)
insert into public.departments (campus_id, name, description, is_active)
select demo_campus.id, seed.name, seed.description, true
from demo_campus
cross join (
  values
    ('Facilities & Maintenance', 'General campus infrastructure, furniture, fixtures and building maintenance.'),
    ('Electrical Services', 'Electrical distribution, lighting, power outlets and electrical fault response.'),
    ('Plumbing & Water Systems', 'Water supply, taps, washrooms, drainage and leakage response.'),
    ('IT & Network Support', 'Campus Wi-Fi, wired networks, routers, connectivity and IT infrastructure.'),
    ('Housekeeping & Sanitation', 'Cleaning, waste collection, washroom hygiene and sanitation.'),
    ('Academic Equipment Support', 'Classroom projectors, smart boards, laboratory equipment and teaching aids.'),
    ('Campus Safety & Security', 'Safety observations, access concerns and security-related campus coordination.'),
    ('Grounds & Landscaping', 'Outdoor areas, pathways, gardens and campus landscaping.')
) as seed(name, description)
on conflict (campus_id, name)
do update set description = excluded.description, is_active = true;

with demo_campus as (
  select id
  from public.campuses
  where slug = 'northstar-demo'
    and is_active = true
)
insert into public.buildings (campus_id, building_name, building_code, is_active)
select demo_campus.id, seed.building_name, seed.building_code, true
from demo_campus
cross join (
  values
    ('Administrative Block', 'ADM'),
    ('Academic Block A', 'ACA'),
    ('Academic Block B', 'ACB'),
    ('AI & Computer Science Block', 'AIC'),
    ('Electronics & Electrical Laboratories', 'EEL'),
    ('Central Library', 'LIB'),
    ('Main Auditorium', 'AUD'),
    ('Student Activity Centre', 'SAC'),
    ('Hostel Block A', 'HST-A'),
    ('Hostel Block B', 'HST-B'),
    ('Central Dining Hall', 'DIN'),
    ('Sports Complex', 'SPT'),
    ('Campus Health Centre', 'HLT'),
    ('Innovation & Incubation Centre', 'IIC')
) as seed(building_name, building_code)
on conflict (campus_id, building_code)
do update set building_name = excluded.building_name, is_active = true;

commit;
