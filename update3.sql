-- Run once after update.sql and update2.sql (Hal mar run garee).
create table if not exists tasks(id bigint generated always as identity primary key, project_id bigint references projects on delete cascade, title text, due date, done boolean default false, note text);
alter table rentals add column if not exists end_d date;
alter table rentals add column if not exists deposit numeric default 0;
alter table rentals add column if not exists terms text;
create table if not exists company(id int primary key default 1, name text, phone text, address text, email text, footer text);
insert into company(id,name) values (1,'Badar Construction Company') on conflict do nothing;
alter table tasks enable row level security;
create policy "read" on tasks for select to authenticated using (true);
create policy "ins" on tasks for insert to authenticated with check (true);
create policy "upd" on tasks for update to authenticated using (true);
create policy "del" on tasks for delete to authenticated using (is_admin());
alter table company enable row level security;
create policy "read" on company for select to authenticated using (true);
create policy "ins" on company for insert to authenticated with check (is_admin());
create policy "upd" on company for update to authenticated using (is_admin());
