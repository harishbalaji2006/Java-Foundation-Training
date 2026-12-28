create database bankdb;
use bankdb;

create table account (
    account_id int primary key,
    account_holder varchar(100) not null,
    balance decimal(12,2) not null,
    opening_balance decimal(12,2) not null,
    account_status varchar(20) not null,
    constraint chk_account_balance check (balance >= 0),
    constraint chk_opening_balance check (opening_balance >= 0),
    constraint chk_account_status check (account_status in ('active', 'blocked', 'closed'))
) engine=innodb;

create table bank_transaction (
    transaction_id int auto_increment primary key,
    account_id int not null,
    related_account_id int null,
    transaction_type varchar(20) not null,
    amount decimal(12,2) not null,
    transaction_time datetime not null default current_timestamp,
    description varchar(200),
    constraint fk_transaction_account
        foreign key (account_id) references account(account_id),
    constraint chk_transaction_amount check (amount > 0),
    constraint chk_transaction_type
        check (transaction_type in ('debit', 'credit', 'fee'))
) engine=innodb;

insert into account
(account_id, account_holder, balance, opening_balance, account_status)
values
(101, 'Arun Kumar', 10000.00, 10000.00, 'active'),
(102, 'Bala Kumar', 5000.00, 5000.00, 'active'),
(103, 'Charan', 2000.00, 2000.00, 'blocked');

-- Task 1: Funds transfer with validation and transaction control.
delimiter $$

create procedure transfer_funds(
    in p_from_account int,
    in p_to_account int,
    in p_amount decimal(10,2)
)
begin
    declare v_from_balance decimal(10,2);
    declare v_to_balance decimal(10,2);
    declare v_from_status varchar(20);
    declare v_to_status varchar(20);

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    if p_amount is null or p_amount <= 0 then
        signal sqlstate '45000'
            set message_text = 'Transfer amount must be greater than zero';
    end if;

    if p_from_account = p_to_account then
        signal sqlstate '45000'
            set message_text = 'Source and destination accounts must be different';
    end if;

    start transaction;
        if p_from_account < p_to_account then
        select balance, account_status
        into v_from_balance, v_from_status
        from account
        where account_id = p_from_account
        for update;

        select balance, account_status
        into v_to_balance, v_to_status
        from account
        where account_id = p_to_account
        for update;
    else
        select balance, account_status
        into v_to_balance, v_to_status
        from account
        where account_id = p_to_account
        for update;

        select balance, account_status
        into v_from_balance, v_from_status
        from account
        where account_id = p_from_account
        for update;
    end if;

    if v_from_status <> 'active' or v_to_status <> 'active' then
        signal sqlstate '45000'
            set message_text = 'Both accounts must be active';
    end if;

    if v_from_balance < p_amount then
        signal sqlstate '45000'
            set message_text = 'Insufficient balance';
    end if;

    update account
    set balance = balance - p_amount
    where account_id = p_from_account;

    update account
    set balance = balance + p_amount
    where account_id = p_to_account;

    insert into bank_transaction
    (account_id, related_account_id, transaction_type, amount, description)
    values
    (p_from_account, p_to_account, 'debit', p_amount, 'Funds transfer debit'),
    (p_to_account, p_from_account, 'credit', p_amount, 'Funds transfer credit');

    commit;
end $$

delimiter ;
select account_id, account_holder, balance, account_status
from account order by account_id;
+------------+----------------+----------+----------------+
| account_id | account_holder | balance  | account_status |
+------------+----------------+----------+----------------+
|        101 | Arun Kumar     | 10000.00 | active         |
|        102 | Bala Kumar     |  5000.00 | active         |
|        103 | Charan         |  2000.00 | blocked        |
+------------+----------------+----------+----------------+
call transfer_funds(101, 102, 1000.00);

select account_id, account_holder, balance
from account
where account_id in (101, 102)
order by account_id;
+------------+----------------+---------+
| account_id | account_holder | balance |
+------------+----------------+---------+
|        101 | Arun Kumar     | 9000.00 |
|        102 | Bala Kumar     | 6000.00 |
+------------+----------------+---------+
-- Task 2: Deliberate failure after debit.
delimiter $$

create procedure demorollback()
begin
    declare exit handler for sqlexception
    begin
        rollback;
        select 'Error occurred. Transaction rolled back.' as result;
    end;

    start transaction;

    update account
    set balance = balance - 500.00
    where account_id = 101;

    signal sqlstate '45000'
        set message_text = 'Deliberate failure after debit';

    update account
    set balance = balance + 500.00
    where account_id = 102;

    commit;
end $$

delimiter ;

select account_id, balance as balance_before_failure
from account
where account_id in (101, 102)
order by account_id;
+------------+------------------------+
| account_id | balance_before_failure |
+------------+------------------------+
|        101 |                9000.00 |
|        102 |                6000.00 |
+------------+------------------------+
call demorollback();
+------------------------------------------+
| result                                   |
+------------------------------------------+
| Error occurred. Transaction rolled back. |
+------------------------------------------+
select account_id, balance as balance_after_rollback
from account
where account_id in (101, 102)
order by account_id;
+------------+------------------------+
| account_id | balance_after_rollback |
+------------+------------------------+
|        101 |                9000.00 |
|        102 |                6000.00 |
+------------+------------------------+
-- Task 3: SAVEPOINT and ROLLBACK TO SAVEPOINT to undo only the fee-posting step and retain the transfer
start transaction;

update account
set balance = balance - 200.00
where account_id = 101 and account_status = 'active'
  and balance >= 200.00;

update account
set balance = balance + 200.00
where account_id = 102 and account_status = 'active';

insert into bank_transaction
(account_id, related_account_id, transaction_type, amount, description)
values
(101, 102, 'debit', 200.00, 'Transfer debit'),
(102, 101, 'credit', 200.00, 'Transfer credit');

savepoint after_transfer;

update account
set balance = balance - 25.00
where account_id = 101;

insert into bank_transaction
(account_id, related_account_id, transaction_type, amount, description)
values
(101, 102, 'fee', 25.00, 'Transfer processing fee');

rollback to savepoint after_transfer;

release savepoint after_transfer;
commit;

select account_id, balance
from account
where account_id in (101, 102)
order by account_id;
+------------+---------+
| account_id | balance |
+------------+---------+
|        101 | 8800.00 |
|        102 | 6200.00 |
+------------+---------+
select transaction_id, account_id, transaction_type, amount, description
from bank_transaction
order by transaction_id;
+----------------+------------+------------------+---------+-----------------------+
| transaction_id | account_id | transaction_type | amount  | description           |
+----------------+------------+------------------+---------+-----------------------+
|              1 |        101 | debit            | 1000.00 | Funds transfer debit  |
|              2 |        102 | credit           | 1000.00 | Funds transfer credit |
|              3 |        101 | debit            |  200.00 | Transfer debit        |
|              4 |        102 | credit           |  200.00 | Transfer credit       |
+----------------+------------+------------------+---------+-----------------------+
-- Task 5: Autocommit demonstration.
set autocommit = 1;
select @@autocommit as autocommit_status;
+-------------------+
| autocommit_status |
+-------------------+
|                 1 |
+-------------------+
update account
set balance = balance + 10.00
where account_id = 101;

rollback;

select account_id, balance
from account
where account_id = 101;
+------------+---------+
| account_id | balance |
+------------+---------+
|        101 | 8810.00 |
+------------+---------+
set autocommit = 0;

update account
set balance = balance + 10.00
where account_id = 101;

rollback;

select account_id, balance
from account
where account_id = 101;
+------------+---------+
| account_id | balance |
+------------+---------+
|        101 | 8810.00 |
+------------+---------+
set autocommit = 1;

select account_id, account_holder, balance, account_status
from account
order by account_id;
+------------+----------------+---------+----------------+
| account_id | account_holder | balance | account_status |
+------------+----------------+---------+----------------+
|        101 | Arun Kumar     | 8810.00 | active         |
|        102 | Bala Kumar     | 6200.00 | active         |
|        103 | Charan         | 2000.00 | blocked        |
+------------+----------------+---------+----------------+
select * from bank_transaction order by transaction_id;
+----------------+------------+--------------------+------------------+---------+---------------------+-----------------------+
| transaction_id | account_id | related_account_id | transaction_type | amount  | transaction_time    | description           |
+----------------+------------+--------------------+------------------+---------+---------------------+-----------------------+
|              1 |        101 |                102 | debit            | 1000.00 | 2026-12-28 12:07:39 | Funds transfer debit  |
|              2 |        102 |                101 | credit           | 1000.00 | 2026-12-28 12:07:39 | Funds transfer credit |
|              3 |        101 |                102 | debit            |  200.00 | 2026-12-28 12:07:39 | Transfer debit        |
|              4 |        102 |                101 | credit           |  200.00 | 2026-12-28 12:07:39 | Transfer credit       |
+----------------+------------+--------------------+------------------+---------+---------------------+-----------------------+
