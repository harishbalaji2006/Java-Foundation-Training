select * from transaction_audit where transaction_id = 106;
select account_id, last_txn_date from accounts where account_id = 1;

update account_transaction
set amount = 800.00, txn_date = '2026-12-12'
where transaction_id = 106;

select * from transaction_audit where transaction_id = 106 order by audit_id;
select account_id, last_txn_date from accounts where account_id = 1;

delete from account_transaction where transaction_id = 106;

select * from transaction_audit where transaction_id = 106 order by audit_id;
select account_id, last_txn_date from accounts where account_id = 1;


update accounts
set balance = -100.00
where account_id = 2;

select account_id, account_type, balance
from accounts
where account_id = 2;

start transaction;

update accounts
set balance = case account_id
    when 1 then 15100.00
    when 2 then 12100.00
    when 3 then 9100.00
    when 4 then 20100.00
    when 5 then -500.00
end
where account_id in (1, 2, 3, 4, 5);


select account_id, balance
from accounts
where account_id in (1, 2, 3, 4, 5)
order by account_id;

rollback;

start transaction;

update accounts
set balance = balance + 100.00
where account_id in (1, 2, 3, 4, 5);

select account_id, balance
from accounts
where account_id in (1, 2, 3, 4, 5)
order by account_id;

commit;
