-- Run once (Hal mar run garee), kadib update8.sql.
alter table rent_payments add column if not exists d date;
alter table expenses add column if not exists extra jsonb default '{}'::jsonb;
alter table payments add column if not exists extra jsonb default '{}'::jsonb;
create table if not exists grid_cols(id bigint generated always as identity primary key, grid text, name text, unique(grid,name));
alter table grid_cols enable row level security;
create policy "read" on grid_cols for select to authenticated using (true);
create policy "ins" on grid_cols for insert to authenticated with check (true);
create policy "upd" on grid_cols for update to authenticated using (true);
create policy "del" on grid_cols for delete to authenticated using (is_admin());
