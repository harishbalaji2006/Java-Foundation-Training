-- 1. loans with more than three overdue unpaid instalments
select
    l.loan_id,
    l.customer_id,
    l.branch_id,
    count(r.repayment_id) as overdue_instalments
from loans l
join repayments r on r.loan_id = l.loan_id
where r.due_date < current_date
  and r.repayment_date is null
group by l.loan_id, l.customer_id, l.branch_id
having count(r.repayment_id) > 3;
+---------+-------------+-----------+---------------------+
| loan_id | customer_id | branch_id | overdue_instalments |
+---------+-------------+-----------+---------------------+
|       1 |           1 |         1 |                   4 |
+---------+-------------+-----------+---------------------+
-- 2. customers who have loans in more than one branch
select
    c.customer_id,
    c.customer_name,
    count(distinct l.branch_id) as branch_count
from customers c
join loans l on l.customer_id = c.customer_id
group by c.customer_id, c.customer_name
having count(distinct l.branch_id) > 1;
+-------------+---------------+--------------+
| customer_id | customer_name | branch_count |
+-------------+---------------+--------------+
|           1 | arun kumar    |            2 |
+-------------+---------------+--------------+
-- 3. guarantors who are also borrowers
select distinct
    g.guarantor_customer_id,
    gc.customer_name as guarantor_name,
    l.customer_id as borrower_customer_id,
    bc.customer_name as borrower_name,
    g.loan_id
from guarantors g
join customers gc on gc.customer_id = g.guarantor_customer_id
join loans l on l.loan_id = g.loan_id
join customers bc on bc.customer_id = l.customer_id
join loans borrower_loan
  on borrower_loan.customer_id = g.guarantor_customer_id;
-----------------------+-------------------+----------------------+-------------------+---------+
| guarantor_customer_id | guarantor_name    | borrower_customer_id | borrower_name     | loan_id |
+-----------------------+-------------------+----------------------+-------------------+---------+
|                     1 | arun kumar        |                    2 | priya devi        |       3 |
|                     2 | priya devi        |                    1 | arun kumar        |       1 |
|                     3 | karthik raj       |                    1 | arun kumar        |       2 |
|                     4 | divya sri         |                    3 | karthik raj       |       4 |
|                     5 | suresh babu       |                    4 | divya sri         |       5 |
|                     6 | meena rani        |                    5 | suresh babu       |       6 |
|                     7 | vijay anand       |                    6 | meena rani        |       7 |
|                     8 | lakshmi narayanan |                    7 | vijay anand       |       8 |
|                     9 | deepak kumar      |                    8 | lakshmi narayanan |       9 |
+-----------------------+-------------------+----------------------+-------------------+---------+
-- 4. branches that have no loans
select
    b.branch_id,
    b.branch_name,
    b.city
from branches b
where not exists (
    select 1
    from loans l
    where l.branch_id = b.branch_id
);
+-----------+---------------+-------------+
| branch_id | branch_name   | city        |
+-----------+---------------+-------------+
|         8 | harbor branch | thoothukudi |
|         9 | temple branch | thanjavur   |
|        10 | lake branch   | kodaikanal  |
+-----------+---------------+-------------+
-- 5. total loan exposure for each customer
select
    c.customer_id,
    c.customer_name,
    coalesce(sum(l.loan_amount), 0) as total_loan_exposure
from customers c
left join loans l on l.customer_id = c.customer_id
group by c.customer_id, c.customer_name;
+-------------+-------------------+---------------------+
| customer_id | customer_name     | total_loan_exposure |
+-------------+-------------------+---------------------+
|           1 | arun kumar        |           700000.00 |
|           2 | priya devi        |           150000.00 |
|           3 | karthik raj       |           300000.00 |
|           4 | divya sri         |           450000.00 |
|           5 | suresh babu       |           120000.00 |
|           6 | meena rani        |           600000.00 |
|           7 | vijay anand       |           180000.00 |
|           8 | lakshmi narayanan |           250000.00 |
|           9 | deepak kumar      |           400000.00 |
|          10 | kavitha selvi     |                0.00 |
+-------------+-------------------+---------------------+
-- 6. customers whose total loan exposure is above their branch average
select
    l.branch_id,
    c.customer_id,
    c.customer_name,
    sum(l.loan_amount) as customer_exposure
from loans l
join customers c on c.customer_id = l.customer_id
join (
    select
        branch_exposure.branch_id,
        avg(branch_exposure.customer_exposure) as average_exposure
    from (
        select
            branch_id,
            customer_id,
            sum(loan_amount) as customer_exposure
        from loans
        group by branch_id, customer_id
    ) branch_exposure
    group by branch_exposure.branch_id
) branch_average on branch_average.branch_id = l.branch_id
group by
    l.branch_id,
    c.customer_id,
    c.customer_name
having sum(l.loan_amount) > max(branch_average.average_exposure);
+-----------+-------------+---------------+-------------------+
| branch_id | customer_id | customer_name | customer_exposure |
+-----------+-------------+---------------+-------------------+
|         1 |           1 | arun kumar    |         500000.00 |
|         2 |           3 | karthik raj   |         300000.00 |
|         3 |           4 | divya sri     |         450000.00 |
+-----------+-------------+---------------+-------------------+
-- 7. same exposure comparison using a correlated subquery
select
    l.branch_id,
    c.customer_id,
    c.customer_name,
    sum(l.loan_amount) as customer_exposure
from loans l
join customers c on c.customer_id = l.customer_id
group by l.branch_id, c.customer_id, c.customer_name
having sum(l.loan_amount) > (
    select avg(customer_exposure)
    from (
        select
            l2.customer_id,
            sum(l2.loan_amount) as customer_exposure
        from loans l2
        where l2.branch_id = l.branch_id
        group by l2.customer_id
    ) branch_exposure
);
+-----------+-------------+---------------+-------------------+
| branch_id | customer_id | customer_name | customer_exposure |
+-----------+-------------+---------------+-------------------+
|         1 |           1 | arun kumar    |         500000.00 |
|         2 |           3 | karthik raj   |         300000.00 |
|         3 |           4 | divya sri     |         450000.00 |
+-----------+-------------+---------------+-------------------+
-- 8. customers who have a loan but no repayment in the last 60 days
select
    c.customer_id,
    c.customer_name
from customers c
where exists (
    select 1
    from loans l
    where l.customer_id = c.customer_id
)
and not exists (
    select 1
    from loans l
    join repayments r on r.loan_id = l.loan_id
    where l.customer_id = c.customer_id
      and r.repayment_date >= current_date - interval '60' day
      and r.repayment_date <= current_date
);
+-------------+-------------------+
| customer_id | customer_name     |
+-------------+-------------------+
|           3 | karthik raj       |
|           5 | suresh babu       |
|           7 | vijay anand       |
|           8 | lakshmi narayanan |
|           9 | deepak kumar      |
+-------------+-------------------+
-- 9. branches whose highest loan is greater than the average of all
-- branch maximum loan amounts (nested subquery)
select
    b.branch_id,
    b.branch_name,
    max(l.loan_amount) as highest_loan
from branches b
join loans l on l.branch_id = b.branch_id
group by b.branch_id, b.branch_name
having max(l.loan_amount) > (
    select avg(branch_maximum)
    from (
        select
            branch_id,
            max(loan_amount) as branch_maximum
        from loans
        group by branch_id
    ) branch_maximums
);
+-----------+----------------+--------------+
| branch_id | branch_name    | highest_loan |
+-----------+----------------+--------------+
|         1 | main branch    |    500000.00 |
|         3 | central branch |    450000.00 |
|         4 | south branch   |    600000.00 |
|         7 | north branch   |    400000.00 |
+-----------+----------------+--------------+
-- 10. total amount repaid by each branch
select
    b.branch_id,
    b.branch_name,
    coalesce(sum(r.amount_paid), 0) as total_repaid
from branches b
left join loans l on l.branch_id = b.branch_id
left join repayments r on r.loan_id = l.loan_id
group by b.branch_id, b.branch_name
order by total_repaid desc;
+-----------+-------------------+--------------+
| branch_id | branch_name       | total_repaid |
+-----------+-------------------+--------------+
|         4 | south branch      |     60000.00 |
|         3 | central branch    |     57000.00 |
|         2 | anna nagar branch |     55000.00 |
|         1 | main branch       |     15000.00 |
|         5 | west branch       |         0.00 |
|         6 | east branch       |         0.00 |
|         7 | north branch      |         0.00 |
|         8 | harbor branch     |         0.00 |
|         9 | temple branch     |         0.00 |
|        10 | lake branch       |         0.00 |
+-----------+-------------------+--------------+
