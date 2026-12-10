-- Run once (Hal mar run garee). Badar Accounts: Admin kaliya.
create table if not exists bank_tx(id bigint generated always as identity primary key, bank text, d date default current_date, kind text check(kind in('cr','dr')), amount numeric default 0, note text, cat text);
alter table bank_tx enable row level security;
create policy "admin read" on bank_tx for select to authenticated using (is_admin());
create policy "admin ins" on bank_tx for insert to authenticated with check (is_admin());
create policy "admin upd" on bank_tx for update to authenticated using (is_admin());
create policy "admin del" on bank_tx for delete to authenticated using (is_admin());
