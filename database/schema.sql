-- Run in a dedicated Supabase project's SQL editor.
create table if not exists public.typing_registrations (
 id uuid primary key, name text not null check (length(name) between 1 and 100),
 phone text not null check (phone ~ '^[6-9][0-9]{9}$'),
 institute text not null check (length(institute) between 1 and 150),
 city text not null check (length(city) between 1 and 80),
 course text not null default '' check (length(course)<=80),
 wpm integer not null check (wpm between 1 and 300),
 amount integer not null check (amount>=100),
 status text not null check (status in ('creating','pending','paid')),
 order_id text unique, payment_id text unique, paid_at timestamptz,
 created_at timestamptz not null default now(),
 check ((status='creating' and order_id is null) or (status in ('pending','paid') and order_id is not null)),
 check ((status='paid' and payment_id is not null and paid_at is not null) or (status<>'paid' and payment_id is null and paid_at is null))
);
alter table public.typing_registrations enable row level security;
revoke all on public.typing_registrations from public, anon, authenticated;
grant select, insert, update on public.typing_registrations to service_role;
