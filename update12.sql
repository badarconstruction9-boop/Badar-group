-- Run once (Hal mar run garee), kadib update11.sql.
alter table rentals add column if not exists prev_bal numeric default 0;
