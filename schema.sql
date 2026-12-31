-- AllConnect initial Supabase schema. Review and harden policies before production.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '', phone text, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table if not exists public.user_roles (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  role text not null check (role in ('customer','seller','service_provider','delivery_partner','admin')),
  created_at timestamptz not null default now(), unique(user_id, role)
);
create table if not exists public.verifications (
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  verification_type text not null, status text not null default 'pending' check(status in ('pending','approved','rejected')),
  submitted_at timestamptz not null default now(), reviewed_at timestamptz
);
create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(), name text not null unique, created_at timestamptz not null default now()
);
create table if not exists public.listings (
  id uuid primary key default gen_random_uuid(), owner_id uuid not null references auth.users(id), category_id uuid references public.categories(id),
  title text not null, description text, listing_type text not null check(listing_type in ('service','product','digital_product')),
  price_minor bigint not null default 0, currency char(3) not null default 'KES', status text not null default 'draft', created_at timestamptz not null default now()
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(), customer_id uuid not null references auth.users(id), status text not null default 'pending',
  currency char(3) not null default 'KES', subtotal_minor bigint not null default 0, commission_bps integer not null default 1000,
  created_at timestamptz not null default now()
);
create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(), order_id uuid not null references public.orders(id) on delete cascade,
  listing_id uuid references public.listings(id), quantity integer not null default 1, unit_price_minor bigint not null default 0
);
create table if not exists public.reviews (
  id uuid primary key default gen_random_uuid(), order_id uuid references public.orders(id), reviewer_id uuid not null references auth.users(id),
  reviewee_id uuid not null references auth.users(id), rating integer not null check(rating between 1 and 5), comment text, created_at timestamptz not null default now()
);
create table if not exists public.delivery_jobs (
  id uuid primary key default gen_random_uuid(), order_id uuid references public.orders(id), delivery_partner_id uuid references auth.users(id),
  status text not null default 'pending', pickup_notes text, dropoff_notes text, created_at timestamptz not null default now()
);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles(id, full_name, phone) values(new.id, coalesce(new.raw_user_meta_data->>'full_name',''), new.raw_user_meta_data->>'phone') on conflict(id) do nothing;
  insert into public.user_roles(user_id, role) values(new.id, 'customer') on conflict(user_id, role) do nothing;
  return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
alter table public.profiles enable row level security;
alter table public.user_roles enable row level security;
alter table public.verifications enable row level security;
alter table public.listings enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.reviews enable row level security;
alter table public.delivery_jobs enable row level security;
create policy "Users read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Users update own profile" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
create policy "Users read own roles" on public.user_roles for select using (auth.uid() = user_id);
create policy "Anyone can view active listings" on public.listings for select using (status = 'active' or auth.uid() = owner_id);
create policy "Owners manage own listings" on public.listings for all using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "Customers read own orders" on public.orders for select using (auth.uid() = customer_id);
create policy "Customers create own orders" on public.orders for insert with check (auth.uid() = customer_id);
