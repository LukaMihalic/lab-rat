-- Lab Rat: file storage for folder Results (Excel, PDF, Prism, images…).
-- Run this once in Supabase → SQL Editor → New query → Run.
-- Creates a private bucket "lab-files". Each person can only read and change files in their own folder.

insert into storage.buckets (id, name, public, file_size_limit)
values ('lab-files', 'lab-files', false, 52428800)
on conflict (id) do update set file_size_limit = excluded.file_size_limit;

drop policy if exists "lab-files read own"   on storage.objects;
drop policy if exists "lab-files insert own" on storage.objects;
drop policy if exists "lab-files update own" on storage.objects;
drop policy if exists "lab-files delete own" on storage.objects;

create policy "lab-files read own" on storage.objects for select to authenticated
  using (bucket_id = 'lab-files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "lab-files insert own" on storage.objects for insert to authenticated
  with check (bucket_id = 'lab-files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "lab-files update own" on storage.objects for update to authenticated
  using (bucket_id = 'lab-files' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "lab-files delete own" on storage.objects for delete to authenticated
  using (bucket_id = 'lab-files' and (storage.foldername(name))[1] = auth.uid()::text);
