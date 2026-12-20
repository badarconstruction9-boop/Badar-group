-- BADAR Construction: Supabase schema. Paste in SQL Editor and Run.
create table profiles(id uuid primary key references auth.users on delete cascade, email text, role text not null default 'user' check(role in('admin','user')));
create function is_admin() returns boolean language sql security definer stable set search_path=public as $$ select exists(select 1 from profiles where id=auth.uid() and role='admin') $$;
create function handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$ begin
 insert into profiles(id,email,role) values(new.id,new.email,case when (select count(*) from profiles)=0 then 'admin' else 'user' end); return new; end $$;
create trigger on_auth_user_created after insert on auth.users for each row execute function handle_new_user();

create table projects(id bigint generated always as identity primary key, name text not null, phone text, loc text, type text, dur int default 3, start date default current_date, price numeric default 0, mode text default 'Cash', pct numeric default 70, im int default 10, prog int default 0, budget numeric default 0, st text default 'Socda', created_at timestamptz default now());
create table payments(id bigint generated always as identity primary key, project_id bigint references projects on delete cascade, d date default current_date, a numeric default 0, t text);
create table expenses(id bigint generated always as identity primary key, project_id bigint references projects on delete cascade, kind text check(kind in('mats','lab','ham','gen')), d date default current_date, n text, t text, q numeric default 1, p numeric default 0, a numeric default 0, o text);
create table taxes(id bigint generated always as identity primary key, project_id bigint references projects on delete cascade, k text, who text default 'Macmiil', a numeric default 0, unique(project_id,k));
create table washmen(id bigint generated always as identity primary key, project_id bigint references projects on delete cascade, name text, start date default current_date, rate numeric default 0, end_d date);
create table advances(id bigint generated always as identity primary key, washman_id bigint references washmen on delete cascade, d date default current_date, a numeric default 0);
create table catalog(id bigint generated always as identity primary key, kind text, name text, unique(kind,name));
create table rentals(id bigint generated always as identity primary key, house text, tenant text, phone text, rent numeric default 0, start text, note text);
create table rent_expenses(id bigint generated always as identity primary key, rental_id bigint references rentals on delete cascade, d date default current_date, a numeric default 0, t text);
create table rent_payments(id bigint generated always as identity primary key, rental_id bigint references rentals on delete cascade, m text, a numeric default 0);

create table parties(id bigint generated always as identity primary key, name text not null, phone text, kind text default 'customer' check(kind in('customer','vendor')), created_at timestamptz default now());
create table entries(id bigint generated always as identity primary key, party_id bigint references parties on delete cascade, kind text check(kind in('inv','pay')), d date default current_date, num text, amount numeric default 0, note text, lines jsonb);

do $$ declare t text; begin foreach t in array array['projects','payments','expenses','taxes','washmen','advances','catalog','rentals','rent_payments','rent_expenses','parties','entries'] loop
 execute format('alter table %I enable row level security',t);
 execute format('create policy "read" on %I for select to authenticated using (true)',t);
 execute format('create policy "ins" on %I for insert to authenticated with check (true)',t);
 execute format('create policy "upd" on %I for update to authenticated using (true)',t);
 execute format('create policy "del" on %I for delete to authenticated using (is_admin())',t);
end loop; end $$;
alter table profiles enable row level security;
create policy "read" on profiles for select to authenticated using (true);
create policy "upd" on profiles for update to authenticated using (is_admin());

insert into catalog(kind,name) values ('mats','Jaajuur'),('mats','Sibidh'),('mats','Loox'),('mats','Marmar'),('mats','Jabis'),('mats','Ranji'),('mats','Jiingad'),('mats','Baxarasaaf'),('mats','Albaab'),('mats','Turkey doors'),('mats','Daaqado'),('mats','GIPS BOARD'),
('roles','Forman'),('roles','Wastaad'),('roles','Kuuli'),('roles','Qalda wade'),('roles','Biyo waraabin'),('roles','Nijaar');

-- v3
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

alter table entries add column if not exists due date;

alter table rentals add column if not exists status text default 'rented';
alter table parties add column if not exists inst numeric default 0;
alter table company add column if not exists pay_no text;
update company set pay_no='426972' where id=1 and pay_no is null;

alter table catalog add column if not exists price numeric default 0;

create table if not exists bank_tx(id bigint generated always as identity primary key, bank text, d date default current_date, kind text check(kind in('cr','dr')), amount numeric default 0, note text, cat text);
alter table bank_tx enable row level security;
create policy "admin read" on bank_tx for select to authenticated using (is_admin());
create policy "admin ins" on bank_tx for insert to authenticated with check (is_admin());
create policy "admin upd" on bank_tx for update to authenticated using (is_admin());
create policy "admin del" on bank_tx for delete to authenticated using (is_admin());

alter table bank_tx add column if not exists void boolean default false;
alter table bank_tx add column if not exists created_by text;
alter table bank_tx add column if not exists created_at timestamptz default now();
alter table bank_tx add column if not exists updated_at timestamptz;
alter table bank_tx add column if not exists edited boolean default false;

alter table rent_payments add column if not exists d date;
alter table expenses add column if not exists extra jsonb default '{}'::jsonb;
alter table payments add column if not exists extra jsonb default '{}'::jsonb;
create table if not exists grid_cols(id bigint generated always as identity primary key, grid text, name text, unique(grid,name));
alter table grid_cols enable row level security;
create policy "read" on grid_cols for select to authenticated using (true);
create policy "ins" on grid_cols for insert to authenticated with check (true);
create policy "upd" on grid_cols for update to authenticated using (true);
create policy "del" on grid_cols for delete to authenticated using (is_admin());

alter table parties add column if not exists extra jsonb default '{}'::jsonb;

alter table rentals add column if not exists owner text;
create table if not exists rent_owner_pay(id bigint generated always as identity primary key, rental_id bigint references rentals on delete cascade, d date default current_date, a numeric default 0, note text);
alter table rent_owner_pay enable row level security;
create policy "read" on rent_owner_pay for select to authenticated using (true);
create policy "ins" on rent_owner_pay for insert to authenticated with check (true);
create policy "upd" on rent_owner_pay for update to authenticated using (true);
create policy "del" on rent_owner_pay for delete to authenticated using (is_admin());

alter table rentals add column if not exists prev_bal numeric default 0;
