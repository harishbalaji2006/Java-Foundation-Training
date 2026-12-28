set @account_id = 101;
set @month_start = '2026-12-01 00:00:00';
set @month_end = '2027-01-01 00:00:00';

with transaction_values as (
    select
        transaction_id,
        account_id,
        transaction_time,
        transaction_type,
        amount,
        description,
        case
            when transaction_type = 'credit' then amount
            when transaction_type in ('debit', 'fee') then -amount
            else 0
        end as signed_amount
    from bank_transaction
    where account_id = @account_id
      and transaction_time < @month_end
),
running_statement as (
    select
        transaction_id,
        account_id,
        transaction_time,
        transaction_type,
        amount,
        description,
        row_number() over (
            partition by account_id
            order by transaction_time, transaction_id
        ) as row_num,
        (
            select opening_balance
            from account
            where account_id = @account_id
        ) + sum(signed_amount) over (
            partition by account_id
            order by transaction_time, transaction_id
            rows between unbounded preceding and current row
        ) as current_balance
    from transaction_values
),
statement_with_previous_balance as (
    select
        transaction_id,
        account_id,
        transaction_time,
        transaction_type,
        amount,
        description,
        row_num,
        lag(current_balance, 1, (
            select opening_balance
            from account
            where account_id = @account_id
        )) over (
            partition by account_id
            order by transaction_time, transaction_id
        ) as previous_balance,
        current_balance
    from running_statement
)
select
    transaction_id,
    transaction_time,
    transaction_type,
    amount,
    description,
    row_num,
    previous_balance,
    current_balance
from statement_with_previous_balance
where transaction_time >= @month_start
  and transaction_time < @month_end
order by transaction_time, transaction_id;
+----------------+---------------------+------------------+---------+----------------------+---------+------------------+-----------------+
| transaction_id | transaction_time    | transaction_type | amount  | description          | row_num | previous_balance | current_balance |
+----------------+---------------------+------------------+---------+----------------------+---------+------------------+-----------------+
|              1 | 2026-12-28 12:07:39 | debit            | 1000.00 | Funds transfer debit |       1 |         10000.00 |         9000.00 |
|              3 | 2026-12-28 12:07:39 | debit            |  200.00 | Transfer debit       |       2 |          9000.00 |         8800.00 |
+----------------+---------------------+------------------+---------+----------------------+---------+------------------+-----------------+
