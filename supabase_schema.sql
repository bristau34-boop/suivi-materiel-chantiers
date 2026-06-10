-- =========================================================
-- SUPABASE - Base de données pour "Suivi Matériel Chantiers"
-- À coller dans Supabase > SQL Editor > New query > Run
-- =========================================================

-- 1) Table principale
create table if not exists public.chantiers_materiel (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid(),

  numero text not null,
  materiel text not null,
  statut text not null default 'attente'
    check (statut in ('attente', 'commande', 'relance', 'recu', 'termine', 'archive')),

  date_demande date not null default current_date,
  date_relance date,
  date_derniere_relance date,
  date_recu date,

  magasin text,
  adresse text,
  notes text,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2) Mise à jour automatique de updated_at
create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_chantiers_materiel_updated_at on public.chantiers_materiel;

create trigger trg_chantiers_materiel_updated_at
before update on public.chantiers_materiel
for each row
execute function public.set_updated_at();

-- 3) Sécurité : activation RLS
alter table public.chantiers_materiel enable row level security;

-- 4) Politiques : chaque utilisateur ne voit que ses propres lignes
drop policy if exists "Lire mes chantiers" on public.chantiers_materiel;
drop policy if exists "Ajouter mes chantiers" on public.chantiers_materiel;
drop policy if exists "Modifier mes chantiers" on public.chantiers_materiel;
drop policy if exists "Supprimer mes chantiers" on public.chantiers_materiel;

create policy "Lire mes chantiers"
on public.chantiers_materiel
for select
to authenticated
using ((select auth.uid()) = user_id);

create policy "Ajouter mes chantiers"
on public.chantiers_materiel
for insert
to authenticated
with check ((select auth.uid()) = user_id);

create policy "Modifier mes chantiers"
on public.chantiers_materiel
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Supprimer mes chantiers"
on public.chantiers_materiel
for delete
to authenticated
using ((select auth.uid()) = user_id);

-- 5) Index utiles
create index if not exists idx_chantiers_materiel_user_id on public.chantiers_materiel(user_id);
create index if not exists idx_chantiers_materiel_statut on public.chantiers_materiel(statut);
create index if not exists idx_chantiers_materiel_date_relance on public.chantiers_materiel(date_relance);

-- 6) Temps réel : utile pour voir les changements sur ordinateur/téléphone sans recharger
-- Si cette ligne affiche une erreur "already member", ce n'est pas grave.
alter publication supabase_realtime add table public.chantiers_materiel;
