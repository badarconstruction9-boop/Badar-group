-- Run once (Hal mar run garee).
alter table catalog add column if not exists price numeric default 0;
