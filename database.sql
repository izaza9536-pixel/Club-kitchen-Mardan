-- Club Kitchen Mardan — database setup (Supabase / PostgreSQL)
-- Run this in the Supabase SQL Editor to create the orders table.

create table orders (
  id bigint generated always as identity primary key,
  order_no text,
  customer_name text,
  phone text,
  address text,
  distance_km numeric,
  payment text,
  items jsonb,
  subtotal numeric,
  gst numeric,
  delivery numeric,
  total numeric,
  status text default 'new',
  created_at timestamptz default now()
);

-- Row Level Security: anyone can place an order,
-- only the logged-in admin can read or update orders.
alter table orders enable row level security;

create policy "anyone can place order"
  on orders for insert to anon with check (true);

create policy "admin can read orders"
  on orders for select to authenticated using (true);

create policy "admin can update orders"
  on orders for update to authenticated using (true);
