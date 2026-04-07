create schema ss11b4;
create table ss11b4.accounts (
account_id serial primary key,
customer_name varchar(100),
balance numeric(12,2)
);
create table ss11b4.transactions (
trans_id serial primary key,
account_id int references ss11b4.accounts(account_id),
amount numeric(12,2),
trans_type varchar(20),
created_at timestamp default now()
);

insert into ss11b4.accounts (customer_name, balance)
values ('Nguyen Van A', 1000.00);

begin;

update ss11b4.accounts 
set balance = balance - 600.00 
where account_id = 1 and balance >= 600.00;

insert into ss11b4.transactions (account_id, amount, trans_type)
values (1, 600.00, 'WITHDRAW');

select * from ss11b4.accounts;
select * from ss11b4.transactions;

begin;

update ss11b4.accounts 
set balance = balance - 500.00 
where account_id = 1;

insert into ss11b4.transactions (account_id, amount, trans_type)
values (999, 500.00, 'WITHDRAW'); 

rollback;

select * from ss11b4.accounts