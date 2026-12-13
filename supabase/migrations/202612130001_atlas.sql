create extension if not exists postgis;
create table public.atlas_records (
 id uuid primary key default gen_random_uuid(),
 owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 local_id text not null,
 payload jsonb not null check(jsonb_typeof(payload)='object'),
 lat double precision not null check(lat between -90 and 90),
 lng double precision not null check(lng between -180 and 180),
 location geography(Point,4326) generated always as (st_setsrid(st_makepoint(lng,lat),4326)::geography) stored,
 updated_at timestamptz not null default now(),
 unique(owner_id,local_id)
);
create index atlas_records_location_idx on public.atlas_records using gist(location);
alter table public.atlas_records enable row level security;
revoke all on public.atlas_records from anon;
grant select,insert,update,delete on public.atlas_records to authenticated;
create policy own_select on public.atlas_records for select to authenticated using (owner_id=auth.uid());
create policy own_insert on public.atlas_records for insert to authenticated with check (owner_id=auth.uid());
create policy own_update on public.atlas_records for update to authenticated using (owner_id=auth.uid()) with check (owner_id=auth.uid());
create policy own_delete on public.atlas_records for delete to authenticated using (owner_id=auth.uid());
