-- Supabase Schema for AroundJos

-- Enable PostGIS
CREATE EXTENSION IF NOT EXISTS postgis;

-- Users
CREATE TABLE IF NOT EXISTS users (
  id UUID REFERENCES auth.users PRIMARY KEY,
  role TEXT DEFAULT 'visitor',
  full_name TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Listings
CREATE TABLE IF NOT EXISTS listings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT UNIQUE,
  category TEXT,
  area TEXT,
  description TEXT,
  address TEXT,
  coordinates GEOGRAPHY(Point, 4326),
  images TEXT[],
  whatsapp TEXT,
  phone TEXT,
  rating NUMERIC DEFAULT 0,
  review_count INTEGER DEFAULT 0,
  featured BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Reviews
CREATE TABLE IF NOT EXISTS reviews (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  listing_id UUID REFERENCES listings(id),
  user_id UUID REFERENCES auth.users,
  rating INTEGER CHECK (rating BETWEEN 1 AND 5),
  comment TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Seed some Jos data
INSERT INTO listings (name, slug, category, area, description, coordinates) VALUES
('Serenity Suites Rayfield', 'serenity-suites-rayfield', 'hotels', 'Rayfield', 'Luxury hotel in Jos', ST_MakePoint(8.8922, 9.8965)::geography),
('Mama Cass Bukuru', 'mama-cass-bukuru', 'restaurants', 'Bukuru', 'Popular local restaurant', ST_MakePoint(8.85, 9.85)::geography)
ON CONFLICT DO NOTHING;