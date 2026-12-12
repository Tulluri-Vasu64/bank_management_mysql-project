-- Create Database
CREATE DATABASE bank_management;
USE bank_management;


-- Display Tables
SHOW TABLES;

-- Display Table Structure
DESC customers;
DESC accounts;
DESC transactions;
DESC branches;
DESC loans;
DESC employees;

-- Display All Customers
SELECT * FROM customers;

-- Find Customer by ID
SELECT *
FROM customers
WHERE customer_id = 1;

-- Find Customers from Hyderabad
SELECT *
FROM customers
WHERE address = 'Hyderabad';

-- Find Customers Whose Name Starts With V
SELECT *
FROM customers
WHERE name LIKE 'V%';

-- Update Customer Phone
UPDATE customers
SET phone = '9999999999'
WHERE customer_id = 1;

-- Delete Customer
DELETE FROM customers
WHERE customer_id = 5;

-- Display All Accounts
SELECT * FROM accounts;

-- Find Account by Account Number
SELECT *
FROM accounts
WHERE account_number = '1000012345';

-- Display Savings Accounts
SELECT *
FROM accounts
WHERE account_type = 'Savings';

-- Display Accounts With Balance Greater Than 10,000
SELECT *
FROM accounts
WHERE balance > 10000;

-- Update Account Balance
UPDATE accounts
SET balance = 7000
WHERE account_id = 1;

-- Deposit Money
UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 1;

-- Record the transaction:
INSERT INTO transactions
(account_id, transaction_type, amount)
VALUES
(1, 'Deposit', 2000);

-- Withdraw Money
UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1
AND balance >= 1000;

-- Record the transaction:
INSERT INTO transactions
(account_id, transaction_type, amount)
VALUES
(1, 'Withdrawal', 1000);

-- Display All Transactions
SELECT * FROM transactions;

-- Display Deposits
SELECT *
FROM transactions
WHERE transaction_type = 'Deposit';

-- Display Withdrawals
SELECT *
FROM transactions
WHERE transaction_type = 'Withdrawal';

-- Find Transactions for Account 1
SELECT *
FROM transactions
WHERE account_id = 1;

-- Total Deposits
SELECT SUM(amount) AS total_deposits
FROM transactions
WHERE transaction_type = 'Deposit';

-- Total Withdrawals
SELECT SUM(amount) AS total_withdrawals
FROM transactions
WHERE transaction_type = 'Withdrawal';

-- Customer + Account Details
SELECT
    c.customer_id,
    c.name,
    c.email,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- Customer + Transaction Details
SELECT
    c.name,
    a.account_number,
    t.transaction_id,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_id = t.account_id;

-- Show Vasu's Account Details
SELECT
    c.name,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
WHERE c.name = 'Vasu';

-- Show Vasu's Transactions
SELECT
    c.name,
    a.account_number,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_id = t.account_id
WHERE c.name = 'Vasu';

-- Aggregate Queries
-- Total Bank Balance
SELECT SUM(balance) AS total_bank_balance
FROM accounts;

-- . Average Account Balance
SELECT AVG(balance) AS average_balance
FROM accounts;

-- Highest Balance
SELECT MAX(balance) AS highest_balance
FROM accounts;

-- Lowest Balance
SELECT MIN(balance) AS lowest_balance
FROM accounts;

-- Number of Customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Number of Accounts
SELECT COUNT(*) AS total_accounts
FROM accounts;

-- Balance in Descending Order
SELECT *
FROM accounts
ORDER BY balance DESC;

-- Top 3 Account Balances
SELECT *
FROM accounts
ORDER BY balance DESC
LIMIT 3;

-- Account Summary
SELECT
    account_type,
    COUNT(*) AS total_accounts,
    SUM(balance) AS total_balance
FROM accounts
GROUP BY account_type;