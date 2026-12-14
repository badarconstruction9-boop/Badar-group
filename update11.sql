-- Run once (Hal mar run garee), kadib update10.sql.
alter table rentals add column if not exists owner text;
create table if not exists rent_owner_pay(id bigint generated always as identity primary key, rental_id bigint references rentals on delete cascade, d date default current_date, a numeric default 0, note text);
alter table rent_owner_pay enable row level security;
create policy "read" on rent_owner_pay for select to authenticated using (true);
create policy "ins" on rent_owner_pay for insert to authenticated with check (true);
create policy "upd" on rent_owner_pay for update to authenticated using (true);
create policy "del" on rent_owner_pay for delete to authenticated using (is_admin());
