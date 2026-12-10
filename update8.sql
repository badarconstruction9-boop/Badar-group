-- Run once (Hal mar run garee), kadib update7.sql.
alter table bank_tx add column if not exists void boolean default false;
alter table bank_tx add column if not exists created_by text;
alter table bank_tx add column if not exists created_at timestamptz default now();
alter table bank_tx add column if not exists updated_at timestamptz;
alter table bank_tx add column if not exists edited boolean default false;
