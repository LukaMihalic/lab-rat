-- Lab Rat: work on a project together (colleagues with their own Lab Rat account).
-- Run this once in Supabase → SQL Editor → New query → Run. It is safe to run again.
--
-- The owner invites people by e-mail and chooses "can view" or "can edit".
-- Invited people see the project in their own Lab Rat; editors can change it and add experiments.
-- Everything else in each account stays private.

alter table public.docs add column if not exists project text;
create index if not exists docs_owner_project on public.docs (user_id, project);

create table if not exists public.project_members (
  owner       uuid not null default auth.uid() references auth.users(id) on delete cascade,
  owner_email text,
  project     text not null,
  email       text not null,                                   -- invited person's e-mail, lower case
  role        text not null default 'view' check (role in ('view','edit')),
  created_at  timestamptz not null default now(),
  primary key (owner, project, email)
);
alter table public.project_members enable row level security;

drop policy if exists "members: owner all"    on public.project_members;
drop policy if exists "members: member reads" on public.project_members;
drop policy if exists "members: member leaves" on public.project_members;
create policy "members: owner all" on public.project_members for all
  using (owner = auth.uid()) with check (owner = auth.uid());
create policy "members: member reads" on public.project_members for select
  using (email = lower(coalesce(auth.jwt()->>'email','')));
create policy "members: member leaves" on public.project_members for delete
  using (email = lower(coalesce(auth.jwt()->>'email','')));

-- the signed-in person's role in someone's project ('view', 'edit' or null)
create or replace function public.lr_role(o uuid, p text) returns text
language sql stable security definer set search_path = public as $$
  select role from public.project_members
   where owner = o and project = p and email = lower(coalesce(auth.jwt()->>'email',''))
   limit 1
$$;
revoke all on function public.lr_role(uuid, text) from public;
grant execute on function public.lr_role(uuid, text) to authenticated;

-- docs: your own rows as before, plus rows of projects shared with you
drop policy if exists "read own"   on public.docs;
drop policy if exists "insert own" on public.docs;
drop policy if exists "update own" on public.docs;
drop policy if exists "delete own" on public.docs;
create policy "read own" on public.docs for select
  using (auth.uid() = user_id or (project is not null and public.lr_role(user_id, project) is not null));
create policy "insert own" on public.docs for insert
  with check (auth.uid() = user_id or (project is not null and public.lr_role(user_id, project) = 'edit'));
create policy "update own" on public.docs for update
  using (auth.uid() = user_id or (project is not null and public.lr_role(user_id, project) = 'edit'))
  with check (auth.uid() = user_id or (project is not null and public.lr_role(user_id, project) = 'edit'));
create policy "delete own" on public.docs for delete
  using (auth.uid() = user_id);
