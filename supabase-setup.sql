-- LogiPractice: execute once in Supabase SQL Editor. Safe to rerun.
begin;
create table if not exists public.lp_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  profile jsonb not null default '{}'::jsonb check (jsonb_typeof(profile) = 'object' and octet_length(profile::text) <= 300000)
);
create table if not exists public.lp_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  progress jsonb not null default '{}'::jsonb check (jsonb_typeof(progress) = 'object' and octet_length(progress::text) <= 300000)
);
alter table public.lp_profiles enable row level security;
alter table public.lp_progress enable row level security;
revoke all on public.lp_profiles, public.lp_progress from public, anon, authenticated;
grant select, insert, update on public.lp_profiles, public.lp_progress to authenticated;
-- All operations are restricted to the authenticated user's own row.
drop policy if exists lp_profile_select on public.lp_profiles;
create policy lp_profile_select on public.lp_profiles for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists lp_profile_insert on public.lp_profiles;
create policy lp_profile_insert on public.lp_profiles for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists lp_profile_update on public.lp_profiles;
create policy lp_profile_update on public.lp_profiles for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists lp_progress_select on public.lp_progress;
create policy lp_progress_select on public.lp_progress for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists lp_progress_insert on public.lp_progress;
create policy lp_progress_insert on public.lp_progress for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists lp_progress_update on public.lp_progress;
create policy lp_progress_update on public.lp_progress for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;
