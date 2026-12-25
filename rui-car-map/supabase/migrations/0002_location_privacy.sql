-- Enforce coordinate generalization on the database, never trust client-supplied public coordinates.
create or replace function public.generalize_post_location() returns trigger language plpgsql as $$ begin new.public_latitude := round(new.private_latitude::numeric,2)::double precision; new.public_longitude := round(new.private_longitude::numeric,2)::double precision; return new; end $$;
drop trigger if exists post_location_generalize on public.post_locations;
create trigger post_location_generalize before insert or update of private_latitude,private_longitude on public.post_locations for each row execute function public.generalize_post_location();
-- Public post location endpoint deliberately omits user-entered detail, notes and exact coordinates.
create or replace function public.get_post_public_location(post_uuid uuid) returns table(city text,district text) language sql stable security definer set search_path=public as $$ select l.city,l.district from public.post_locations l join public.posts p on p.id=l.post_id where l.post_id=post_uuid and p.status='published' limit 1 $$;
grant execute on function public.get_post_public_location(uuid) to anon,authenticated;
