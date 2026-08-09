-- Run this once in Supabase: Dashboard -> SQL Editor -> New Query -> paste -> Run

create table if not exists public.profile_content (
  id int primary key default 1,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz default now()
);

insert into public.profile_content (id, data)
values (1, '{}'::jsonb)
on conflict (id) do nothing;

alter table public.profile_content enable row level security;

create policy "Public can read profile"
  on public.profile_content for select
  using (true);

create policy "Only logged-in owner can update profile"
  on public.profile_content for update
  using (auth.role() = 'authenticated');
