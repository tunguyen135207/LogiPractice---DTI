-- Run once in the Supabase SQL Editor; safe to rerun.
-- Only the server (service_role) may reserve requests or read usage.
create table if not exists public.lp_ai_usage (
  day date not null,
  bucket text not null,
  used integer not null default 0 check (used >= 0),
  primary key (day, bucket)
);
alter table public.lp_ai_usage enable row level security;
revoke all on public.lp_ai_usage from public, anon, authenticated;
create or replace function public.lp_reserve_ai(p_user uuid, p_mode text)
returns boolean language plpgsql security definer set search_path = '' as $$
declare
  d date := (now() at time zone 'UTC')::date;
  b text := p_user::text || ':' || p_mode;
  u integer;
  g integer;
  lim integer;
begin
  if p_user is null or p_mode is null or p_mode not in ('chat','grade') then return false; end if;
  lim := case when p_mode = 'chat' then 20 else 10 end;
  -- Serialize reservations for the day, including the shared cap.
  perform pg_catalog.pg_advisory_xact_lock(7142026);
  select used into g from public.lp_ai_usage where day=d and bucket='global';
  select used into u from public.lp_ai_usage where day=d and bucket=b;
  if coalesce(g,0)>=100 or coalesce(u,0)>=lim then return false; end if;
  insert into public.lp_ai_usage(day,bucket,used) values(d,'global',1),(d,b,1)
    on conflict(day,bucket) do update set used=public.lp_ai_usage.used+1;
  return true;
end;
$$;
revoke all on function public.lp_reserve_ai(uuid,text) from public, anon, authenticated;
grant execute on function public.lp_reserve_ai(uuid,text) to service_role;
