-- =====================================================================
-- Sage Studio Admin Portal & Dynamic CMS Schema
-- Extends catalogue_products, adds site_content, gallery_items,
-- studio_services, admin order status RPC, site-media storage bucket,
-- and auto-promotes sagestudio.ke@gmail.com as default admin.
-- =====================================================================

begin;

-- ---------------------------------------------------------------------
-- 1. Auto-promote default admin email (sagestudio.ke@gmail.com)
-- ---------------------------------------------------------------------
create or replace function public.promote_default_admin()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_email text;
begin
  select lower(u.email) into v_email
  from auth.users u
  where u.id = new.id;

  if v_email = 'sagestudio.ke@gmail.com' then
    new.role := 'admin';
  end if;
  return new;
end;
$$;

drop trigger if exists profiles_promote_default_admin on public.profiles;
create trigger profiles_promote_default_admin
  before insert on public.profiles
  for each row execute function public.promote_default_admin();

-- Promote existing sagestudio.ke@gmail.com profile if already registered
update public.profiles p
set role = 'admin'
from auth.users u
where p.id = u.id
  and lower(u.email) = 'sagestudio.ke@gmail.com'
  and p.role <> 'admin';

-- ---------------------------------------------------------------------
-- 2. Expand catalogue_products & grant admin write access
-- ---------------------------------------------------------------------
alter table public.catalogue_products
  add column if not exists custom_price_usd numeric(12,2),
  add column if not exists cover_only_price_usd numeric(12,2),
  add column if not exists price_usd_label text,
  add column if not exists hover_image text not null default '',
  add column if not exists category text not null default 'SOFAS',
  add column if not exists description text not null default '',
  add column if not exists size text not null default 'Standard',
  add column if not exists length text not null default 'Custom',
  add column if not exists cushion_type text not null default 'Pocket springs & density foam',
  add column if not exists crafted_in text not null default '',
  add column if not exists makers text[] not null default '{}',
  add column if not exists materials text[] not null default '{}',
  add column if not exists wood_type text not null default '',
  add column if not exists dimensions text not null default '',
  add column if not exists availability text not null default 'Made to order. Custom finishes available.',
  add column if not exists details text[] not null default '{}',
  add column if not exists is_new boolean not null default false,
  add column if not exists sort_order integer not null default 0;

grant insert, update, delete on public.catalogue_products to authenticated;

drop policy if exists "admins insert catalogue" on public.catalogue_products;
create policy "admins insert catalogue"
  on public.catalogue_products for insert
  to authenticated
  with check ((select public.is_admin()));

drop policy if exists "admins update catalogue" on public.catalogue_products;
create policy "admins update catalogue"
  on public.catalogue_products for update
  to authenticated
  using ((select public.is_admin()))
  with check ((select public.is_admin()));

drop policy if exists "admins delete catalogue" on public.catalogue_products;
create policy "admins delete catalogue"
  on public.catalogue_products for delete
  to authenticated
  using ((select public.is_admin()));

-- ---------------------------------------------------------------------
-- 3. Store settings admin update policy
-- ---------------------------------------------------------------------
grant update on public.store_settings to authenticated;

drop policy if exists "admins update store settings" on public.store_settings;
create policy "admins update store settings"
  on public.store_settings for update
  to authenticated
  using ((select public.is_admin()))
  with check ((select public.is_admin()));

-- ---------------------------------------------------------------------
-- 4. Editable Site Content (Home Hero, Announcements, Story, Info Centre)
-- ---------------------------------------------------------------------
create table if not exists public.site_content (
  key        text primary key,
  value      jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

drop trigger if exists site_content_updated_at on public.site_content;
create trigger site_content_updated_at
  before update on public.site_content
  for each row execute function public.set_updated_at();

alter table public.site_content enable row level security;

drop policy if exists "site content is publicly readable" on public.site_content;
create policy "site content is publicly readable"
  on public.site_content for select
  to anon, authenticated
  using (true);

drop policy if exists "admins manage site content" on public.site_content;
create policy "admins manage site content"
  on public.site_content for all
  to authenticated
  using ((select public.is_admin()))
  with check ((select public.is_admin()));

grant select on public.site_content to anon, authenticated;
grant insert, update, delete on public.site_content to authenticated;

-- ---------------------------------------------------------------------
-- 5. Editable Gallery Items
-- ---------------------------------------------------------------------
create table if not exists public.gallery_items (
  id                text primary key,
  title             text not null,
  category          text not null default 'STUDIO STUDY',
  image             text not null default '',
  description       text not null default '',
  year              text not null default '2025',
  accent_color_hex  text not null default '#690400',
  surface_color_hex text not null default '#E6E3E2',
  featured          boolean not null default false,
  story_details     text not null default '',
  active            boolean not null default true,
  sort_order        integer not null default 0,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);

drop trigger if exists gallery_items_updated_at on public.gallery_items;
create trigger gallery_items_updated_at
  before update on public.gallery_items
  for each row execute function public.set_updated_at();

alter table public.gallery_items enable row level security;

drop policy if exists "gallery items are publicly readable" on public.gallery_items;
create policy "gallery items are publicly readable"
  on public.gallery_items for select
  to anon, authenticated
  using (true);

drop policy if exists "admins manage gallery items" on public.gallery_items;
create policy "admins manage gallery items"
  on public.gallery_items for all
  to authenticated
  using ((select public.is_admin()))
  with check ((select public.is_admin()));

grant select on public.gallery_items to anon, authenticated;
grant insert, update, delete on public.gallery_items to authenticated;

-- ---------------------------------------------------------------------
-- 6. Editable Studio Services
-- ---------------------------------------------------------------------
create table if not exists public.studio_services (
  id           text primary key,
  title        text not null,
  subtitle     text not null default '',
  category     text not null default '',
  description  text not null default '',
  deliverables text[] not null default '{}',
  image        text not null default '',
  active       boolean not null default true,
  sort_order   integer not null default 0,
  created_at   timestamptz not null default now(),
  updated_at   timestamptz not null default now()
);

drop trigger if exists studio_services_updated_at on public.studio_services;
create trigger studio_services_updated_at
  before update on public.studio_services
  for each row execute function public.set_updated_at();

alter table public.studio_services enable row level security;

drop policy if exists "studio services are publicly readable" on public.studio_services;
create policy "studio services are publicly readable"
  on public.studio_services for select
  to anon, authenticated
  using (true);

drop policy if exists "admins manage studio services" on public.studio_services;
create policy "admins manage studio services"
  on public.studio_services for all
  to authenticated
  using ((select public.is_admin()))
  with check ((select public.is_admin()));

grant select on public.studio_services to anon, authenticated;
grant insert, update, delete on public.studio_services to authenticated;

-- ---------------------------------------------------------------------
-- 7. Admin RPC to update order status safely
-- ---------------------------------------------------------------------
create or replace function public.admin_update_order_status(
  p_order_id uuid,
  p_status text
)
returns public.orders
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_order public.orders;
begin
  if not coalesce(public.is_admin(), false) then
    raise exception 'Only administrators can update order status' using errcode = '42501';
  end if;

  if p_status not in ('pending_payment', 'paid', 'failed', 'cancelled', 'fulfilled') then
    raise exception 'Invalid order status: %', p_status using errcode = '22023';
  end if;

  update public.orders
  set status = p_status,
      paid_at = case
        when p_status in ('paid', 'fulfilled') then coalesce(paid_at, now())
        else paid_at
      end
  where id = p_order_id
  returning * into v_order;

  if v_order.id is null then
    raise exception 'Order not found' using errcode = 'P0002';
  end if;

  return v_order;
end;
$$;

revoke execute on function public.admin_update_order_status(uuid, text) from public, anon;
grant execute on function public.admin_update_order_status(uuid, text) to authenticated;

-- ---------------------------------------------------------------------
-- 8. Public Storage bucket for site & product media (admin-only writes)
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'site-media',
  'site-media',
  true,
  10485760,
  array['image/jpeg', 'image/png', 'image/webp', 'image/gif']
)
on conflict (id) do nothing;

drop policy if exists "site media is publicly readable" on storage.objects;
create policy "site media is publicly readable"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'site-media');

drop policy if exists "admins upload site media" on storage.objects;
create policy "admins upload site media"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'site-media' and (select public.is_admin()));

drop policy if exists "admins update site media" on storage.objects;
create policy "admins update site media"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'site-media' and (select public.is_admin()));

drop policy if exists "admins delete site media" on storage.objects;
create policy "admins delete site media"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'site-media' and (select public.is_admin()));

commit;
