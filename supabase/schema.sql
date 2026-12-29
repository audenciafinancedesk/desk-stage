-- Schéma appliqué le 20/12/2026 (migration desk_stage_schema)
create table public.desk_owner (user_id uuid primary key references auth.users(id) on delete cascade, created_at timestamptz default now());
create or replace function public.is_owner() returns boolean language sql stable security definer set search_path = public as $$ select exists (select 1 from public.desk_owner where user_id = auth.uid()); $$;
create or replace function public.claim_owner() returns trigger language plpgsql security definer set search_path = public as $$ begin if not exists (select 1 from public.desk_owner) then insert into public.desk_owner(user_id) values (new.id); end if; return new; end $$;
create trigger on_auth_user_created after insert on auth.users for each row execute function public.claim_owner();
-- Tables cibles, contacts, candidatures, seances, veilles : voir la migration ; RLS « proprietaire » = public.is_owner() sur chacune.

-- Ajout du 29/12/2026 (migration agenda_evenements_reseau) : rendez-vous réseau. date_debut vide = cercle ou programme permanent.
create table public.agenda (
  id text primary key default (gen_random_uuid())::text, nom text not null, organisateur text,
  categorie text not null default 'finance' check (categorie in ('finance','luxe','alumni','etudiants')),
  priorite text not null default 'B' check (priorite in ('A','B','C')),
  ville text, lieu text, date_debut date, date_fin date, horaires text, prix text,
  acces text not null default 'a_confirmer' check (acces in ('ouvert','inscription','a_confirmer','contact')),
  acces_detail text, qui text, interet text, approche text, lien text, date_limite date, date_action date,
  statut text not null default 'repere' check (statut in ('repere','inscrit','fait','ecarte')),
  notes text, verifie_le date default current_date, created_at timestamptz default now());
alter table public.agenda enable row level security;
create policy proprietaire on public.agenda for all to authenticated using (public.is_owner()) with check (public.is_owner());
revoke all on public.agenda from anon;
grant select, insert, update, delete on public.agenda to authenticated;

-- Ajout du 29/12/2026 (migration emploi_du_temps_google_agenda) : copie réduite de Google Agenda.
-- occupe = bloque ; absent = séjour qui bloque ; trajet = jour de voyage ; souple = révision déplaçable ; lieu = ville où se trouve Thomas.
create table public.emploi_du_temps (
  id text primary key, titre text not null, debut timestamptz not null, fin timestamptz not null,
  journee boolean not null default false,
  nature text not null default 'occupe' check (nature in ('occupe','absent','trajet','souple','lieu')),
  ville text, agenda text, maj timestamptz not null default now(), check (fin >= debut));
alter table public.emploi_du_temps enable row level security;
create policy proprietaire on public.emploi_du_temps for all to authenticated using (public.is_owner()) with check (public.is_owner());
revoke all on public.emploi_du_temps from anon;
grant select, insert, update, delete on public.emploi_du_temps to authenticated;
