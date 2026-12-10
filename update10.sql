-- Run once (Hal mar run garee), kadib update9.sql.
alter table parties add column if not exists extra jsonb default '{}'::jsonb;
