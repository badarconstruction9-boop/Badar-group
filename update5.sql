-- Run once (Hal mar run garee).
alter table rentals add column if not exists status text default 'rented';
alter table parties add column if not exists inst numeric default 0;
alter table company add column if not exists pay_no text;
update company set pay_no='426972' where id=1 and pay_no is null;
