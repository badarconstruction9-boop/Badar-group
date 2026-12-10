-- Run once after update.sql (Hal mar run garee).
create table if not exists parties(id bigint generated always as identity primary key, name text not null, phone text, kind text default 'customer' check(kind in('customer','vendor')), created_at timestamptz default now());
create table if not exists entries(id bigint generated always as identity primary key, party_id bigint references parties on delete cascade, kind text check(kind in('inv','pay')), d date default current_date, num text, amount numeric default 0, note text, lines jsonb);
alter table parties enable row level security;
create policy "read" on parties for select to authenticated using (true);
create policy "ins" on parties for insert to authenticated with check (true);
create policy "upd" on parties for update to authenticated using (true);
create policy "del" on parties for delete to authenticated using (is_admin());
alter table entries enable row level security;
create policy "read" on entries for select to authenticated using (true);
create policy "ins" on entries for insert to authenticated with check (true);
create policy "upd" on entries for update to authenticated using (true);
create policy "del" on entries for delete to authenticated using (is_admin());
