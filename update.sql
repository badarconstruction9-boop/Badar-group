-- Run ONLY if you already ran the old schema.sql. (Haddii hore u run gareysay schema.sql.)
alter table projects add column if not exists budget numeric default 0;
alter table rentals add column if not exists note text;
create table if not exists rent_expenses(id bigint generated always as identity primary key, rental_id bigint references rentals on delete cascade, d date default current_date, a numeric default 0, t text);
alter table rent_expenses enable row level security;
create policy "read" on rent_expenses for select to authenticated using (true);
create policy "ins" on rent_expenses for insert to authenticated with check (true);
create policy "upd" on rent_expenses for update to authenticated using (true);
create policy "del" on rent_expenses for delete to authenticated using (is_admin());
