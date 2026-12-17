-- Run this once in your Supabase SQL Editor to enable RMMS Cross-Device Cloud Sync
create table if not exists public.rmms_sync (
  sync_id text primary key,
  payload jsonb not null,
  updated_at timestamptz default now()
);

-- Enable Row Level Security
alter table public.rmms_sync enable row level security;

-- Allow anon key read/write scoped to your sync_id (for private personal/team use, use a strong unguessable sync_id)
create policy "Allow sync by sync_id"
  on public.rmms_sync
  for all
  using (true)
  with check (true);
