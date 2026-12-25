# Rui Car Map

Automotive Photography & Spotting Community. This app lives in `rui-car-map/` to keep the existing Rui-1 project intact.

## Stack
Next.js 15, TypeScript, Supabase (Auth/Postgres/Storage), MapLibre GL + OpenStreetMap-compatible styles.

## Local setup
1. `cd rui-car-map && npm install`
2. Copy `.env.example` to `.env.local` and fill in the Supabase project URL and anon key.
3. Apply migrations in order in the Supabase SQL Editor: `supabase/migrations/0001_initial.sql`, then `supabase/migrations/0002_location_privacy.sql`.
4. Create a public Storage bucket named `post-images` (upload policies are in the migration).
5. `npm run dev`

## Deploy
Import this GitHub repository into Vercel and set **Root Directory** to `rui-car-map`. Add the environment variables from `.env.example`. Do not expose the Supabase service-role key in browser variables. Configure Supabase Auth redirect URLs for the production domain.

## Privacy design
The browser never requests geolocation. Exact selected coordinates are stored separately and protected by owner-only RLS. Public map RPCs return only intentionally generalized coordinates; do not expose private coordinate columns in public APIs. Users should avoid entering private addresses or identifying vehicle/owner details. Location blur is a privacy layer, not a guarantee of anonymity.

## Current implementation status
Initial app shell and database migration are being built. Authentication providers, image processing/EXIF stripping, production map clustering, moderation, push notifications, admin workflows and automated test coverage require subsequent implementation and configuration. No demo posts are seeded.
