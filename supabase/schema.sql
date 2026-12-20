-- Schéma appliqué le 20/12/2026 (migration desk_stage_schema)
create table public.desk_owner (user_id uuid primary key references auth.users(id) on delete cascade, created_at timestamptz default now());
create or replace function public.is_owner() returns boolean language sql stable security definer set search_path = public as $$ select exists (select 1 from public.desk_owner where user_id = auth.uid()); $$;
create or replace function public.claim_owner() returns trigger language plpgsql security definer set search_path = public as $$ begin if not exists (select 1 from public.desk_owner) then insert into public.desk_owner(user_id) values (new.id); end if; return new; end $$;
create trigger on_auth_user_created after insert on auth.users for each row execute function public.claim_owner();
-- Tables cibles, contacts, candidatures, seances, veilles : voir la migration ; RLS « proprietaire » = public.is_owner() sur chacune.
