-- Sample data for bank_branch_db
USE bank_branch_db;

INSERT INTO branch
(branch_code, branch_name, address_line, city, state, postal_code)
VALUES
('MDU001', 'Madurai Main Branch', '12 West Veli Street', 'Madurai', 'Tamil Nadu', '625001'),
('CHN002', 'Chennai Central Branch', '45 Anna Salai', 'Chennai', 'Tamil Nadu', '600002');

INSERT INTO customer
(full_name, email, phone, address_line, city, state, postal_code, created_at)
VALUES
('Ananya Raman', 'ananya@example.com', '9876501001', '8 Lake View Road', 'Madurai', 'Tamil Nadu', '625020', '2023-08-14'),
('Karthik Iyer', 'karthik@example.com', '9876501002', '21 KK Nagar', 'Madurai', 'Tamil Nadu', '625020', '2022-11-02'),
('Meera Nair', 'meera@example.com', '9876501003', '9 Green Park', 'Chennai', 'Tamil Nadu', '600028', '2024-01-19'),
('Ravi Kumar', 'ravi@example.com', '9876501004', '16 Ellis Nagar', 'Madurai', 'Tamil Nadu', '625016', '2021-06-30');

INSERT INTO relationship_manager
(branch_id, manager_name, email)
VALUES
(1, 'Priya Subramanian', 'priya.rm@example.com'),
(1, 'Arun Prakash', 'arun.rm@example.com'),
(2, 'Divya Menon', 'divya.rm@example.com');

INSERT INTO account
(account_number, branch_id, manager_id, account_type, balance, opened_on)
VALUES
('MDU1000001', 1, 1, 'SAVINGS', 42500.75, '2026-10-05'),
('MDU1000002', 1, 2, 'CURRENT', 125000.00, '2026-11-12'),
('MDU1000003', 1, 1, 'SALARY', 18500.00, '2026-09-28'),
('CHN2000001', 2, 3, 'SAVINGS', 87500.25, '2026-10-21'),
('MDU1000004', 1, 2, 'FIXED_DEPOSIT', 250000.00, '2026-07-03');

INSERT INTO account_holder (account_id, customer_id, holder_role, added_on)
VALUES
(1, 1, 'PRIMARY', '2026-10-05'),
(2, 2, 'PRIMARY', '2026-11-12'),
(3, 4, 'PRIMARY', '2026-09-28'),
(4, 3, 'PRIMARY', '2026-10-21'),
(5, 1, 'PRIMARY', '2026-07-03'),
(5, 2, 'JOINT', '2026-07-03');

-- Example UPDATE
UPDATE account
SET balance = 44000.75
WHERE account_number = 'MDU1000001';

-- Example DELETE (delete a relationship row, not the account itself)
DELETE FROM account_holder
WHERE account_id = 5 AND customer_id = 2;

-- Accounts opened in the previous calendar quarter with balance > 20,000.
-- Quarter boundaries are derived from the current date.
SET @quarter_start = MAKEDATE(YEAR(CURDATE()), 1)
    + INTERVAL (QUARTER(CURDATE()) - 1) * 3 MONTH;
SET @previous_quarter_start = @quarter_start - INTERVAL 3 MONTH;

SELECT
    a.account_number, a.account_type, a.balance, a.opened_on,
    c.full_name, b.branch_name, rm.manager_name
FROM account AS a
JOIN account_holder AS ah ON ah.account_id = a.account_id
JOIN customer AS c ON c.customer_id = ah.customer_id
JOIN branch AS b ON b.branch_id = a.branch_id
JOIN relationship_manager AS rm
  ON rm.manager_id = a.manager_id AND rm.branch_id = a.branch_id
WHERE a.opened_on >= @previous_quarter_start
  AND a.opened_on < @quarter_start
  AND a.balance > 20000
  AND a.account_type IN ('SAVINGS', 'CURRENT', 'SALARY')
  AND (b.city = 'Madurai' OR b.city = 'Chennai')
  AND a.account_number LIKE 'MDU%';
