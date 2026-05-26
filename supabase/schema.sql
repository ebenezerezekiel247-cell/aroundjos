-- AroundJos Schema
create extension if not exists "postgis";

create table public.listings (
  id uuid default gen_random_uuid() primary key,
  name text not null,
  slug text unique,
  category text,
  area text,
  description text,
  address text,
  coordinates geography(Point, 4326),
  images text[],
  rating numeric default 0,
  review_count integer default 0,
  created_at timestamp default now()
);

-- Add more tables as needed