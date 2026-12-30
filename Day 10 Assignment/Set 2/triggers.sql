delimiter $$

-- 1. Audit every inserted transaction and maintain last_txn_date.
create trigger trg_transaction_after_insert
after insert on account_transaction
for each row
begin
    insert into transaction_audit
    (transaction_id, action_type, new_account_id,
     new_transaction_type, new_amount, new_txn_date, changed_by)
    values
    (new.transaction_id, 'insert', new.account_id,
     new.transaction_type, new.amount, new.txn_date, user());

    update accounts
    set last_txn_date = (
        select max(t.txn_date)
        from account_transaction t
        where t.account_id = new.account_id
    )
    where account_id = new.account_id;
end $$

-- 2. Audit every updated transaction and maintain affected accounts.
create trigger trg_transaction_after_update
after update on account_transaction
for each row
begin
    insert into transaction_audit
    (transaction_id, action_type,
     old_account_id, new_account_id,
     old_transaction_type, new_transaction_type,
     old_amount, new_amount, old_txn_date, new_txn_date,
     changed_by)
    values
    (new.transaction_id, 'update',
     old.account_id, new.account_id,
     old.transaction_type, new.transaction_type,
     old.amount, new.amount, old.txn_date, new.txn_date,
     user());

    update accounts
    set last_txn_date = (
        select max(t.txn_date)
        from account_transaction t
        where t.account_id = old.account_id
    )
    where account_id = old.account_id;

    if new.account_id <> old.account_id then
        update accounts
        set last_txn_date = (
            select max(t.txn_date)
            from account_transaction t
            where t.account_id = new.account_id
        )
        where account_id = new.account_id;
    end if;
end $$

-- 3. Audit deleted transactions and recalculate the account date.
create trigger trg_transaction_after_delete
after delete on account_transaction
for each row
begin
    insert into transaction_audit
    (transaction_id, action_type, old_account_id,
     old_transaction_type, old_amount, old_txn_date, changed_by)
    values
    (old.transaction_id, 'delete', old.account_id,
     old.transaction_type, old.amount, old.txn_date, user());

    update accounts
    set last_txn_date = (
        select max(t.txn_date)
        from account_transaction t
        where t.account_id = old.account_id
    )
    where account_id = old.account_id;
end $$

-- 4. Reject a savings balance update if it would be negative.
create trigger trg_savings_balance_before_update
before update on accounts
for each row
begin
    if new.account_type = 'savings' and new.balance < 0 then
        signal sqlstate '45000'
        set message_text = 'savings account balance cannot be negative';
    end if;
end $$

delimiter ;
