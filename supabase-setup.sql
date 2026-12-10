-- DataVault Cloud Storage: bucket and per-user access policies
-- Run this once in Supabase Dashboard -> SQL Editor.
-- Files use the object path: <auth.uid()>/<timestamp>_<filename>

insert into storage.buckets (id, name, public)
values ('datavault', 'datavault', false)
on conflict (id) do update set public = false;

drop policy if exists "DataVault users can list own files" on storage.objects;
create policy "DataVault users can list own files"
on storage.objects for select
to authenticated
using (
  bucket_id = 'datavault'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "DataVault users can upload own files" on storage.objects;
create policy "DataVault users can upload own files"
on storage.objects for insert
to authenticated
with check (
  bucket_id = 'datavault'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "DataVault users can delete own files" on storage.objects;
create policy "DataVault users can delete own files"
on storage.objects for delete
to authenticated
using (
  bucket_id = 'datavault'
  and (storage.foldername(name))[1] = auth.uid()::text
);

drop policy if exists "DataVault users can update own files" on storage.objects;
create policy "DataVault users can update own files"
on storage.objects for update
to authenticated
using (
  bucket_id = 'datavault'
  and (storage.foldername(name))[1] = auth.uid()::text
)
with check (
  bucket_id = 'datavault'
  and (storage.foldername(name))[1] = auth.uid()::text
);
