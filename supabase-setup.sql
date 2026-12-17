-- Run in Supabase SQL Editor
create extension if not exists pgcrypto;
create table if not exists public.profiles(id uuid primary key references auth.users(id) on delete cascade,full_name text default '',bio text default '',about text default '',skills text[] default '{}',contact_email text default '',updated_at timestamptz default now());
alter table public.profiles enable row level security;
create policy "Public profile read" on public.profiles for select using(true);
create policy "Owner profile insert" on public.profiles for insert to authenticated with check(auth.uid()=id);
create policy "Owner profile update" on public.profiles for update to authenticated using(auth.uid()=id) with check(auth.uid()=id);
create table if not exists public.portfolio_files(id uuid primary key default gen_random_uuid(),owner_id uuid not null references auth.users(id) on delete cascade,file_name text not null,storage_path text not null,public_url text not null,mime_type text default '',file_size bigint default 0,category text default 'Other',is_public boolean default false,created_at timestamptz default now());
alter table public.portfolio_files enable row level security;
create policy "Owner reads own files" on public.portfolio_files for select to authenticated using(auth.uid()=owner_id);
create policy "Owner inserts own files" on public.portfolio_files for insert to authenticated with check(auth.uid()=owner_id);
create policy "Owner updates own files" on public.portfolio_files for update to authenticated using(auth.uid()=owner_id) with check(auth.uid()=owner_id);
create policy "Owner deletes own files" on public.portfolio_files for delete to authenticated using(auth.uid()=owner_id);
create or replace view public.public_portfolio_files as select id,file_name,public_url,mime_type,file_size,category,created_at from public.portfolio_files where is_public=true;
insert into storage.buckets(id,name,public) values('portfolio-files','portfolio-files',true) on conflict(id) do update set public=true;
create policy "Upload to own folder" on storage.objects for insert to authenticated with check(bucket_id='portfolio-files' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "Delete own uploads" on storage.objects for delete to authenticated using(bucket_id='portfolio-files' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "Update own uploads" on storage.objects for update to authenticated using(bucket_id='portfolio-files' and (storage.foldername(name))[1]=auth.uid()::text) with check(bucket_id='portfolio-files' and (storage.foldername(name))[1]=auth.uid()::text);
