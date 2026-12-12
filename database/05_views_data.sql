-- you can create a view once and then simply use:
SELECT * FROM customer_accounts;

-- View Customer Account Details
CREATE VIEW customer_accounts AS
SELECT
    c.customer_id,
    c.name,
    c.email,
    c.phone,
    a.account_id,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

-- View Customer Transactions
CREATE VIEW customer_transactions AS
SELECT
    t.transaction_id,
    c.customer_id,
    c.name,
    a.account_number,
    a.account_type,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id
JOIN transactions t
ON a.account_id = t.account_id;


-- View Only Deposits
CREATE VIEW deposit_transactions AS
SELECT
    t.transaction_id,
    c.name,
    a.account_number,
    t.amount,
    t.transaction_date
FROM transactions t
JOIN accounts a
ON t.account_id = a.account_id
JOIN customers c
ON a.customer_id = c.customer_id
WHERE t.transaction_type = 'Deposit';

-- View Only Withdrawals
CREATE VIEW withdrawal_transactions AS
SELECT
    t.transaction_id,
    c.name,
    a.account_number,
    t.amount,
    t.transaction_date
FROM transactions t
JOIN accounts a
ON t.account_id = a.account_id
JOIN customers c
ON a.customer_id = c.customer_id
WHERE t.transaction_type = 'Withdrawal';

SELECT * FROM withdrawal_transactions;


-- View Account Summary
CREATE VIEW account_summary AS
SELECT
    account_type,
    COUNT(*) AS total_accounts,
    SUM(balance) AS total_balance,
    AVG(balance) AS average_balance
FROM accounts
GROUP BY account_type;

SELECT * FROM account_summary;

-- View Customer Balance
CREATE VIEW customer_balance AS
SELECT
    c.customer_id,
    c.name,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;

SELECT * FROM customer_balance;

-- Search a Customer Using the View
SELECT *
FROM customer_balance
WHERE name = 'Vasu';

-- Find accounts with balance greater than ₹10,000:
SELECT *
FROM customer_balance
WHERE balance > 10000;

-- Update a VIEW
UPDATE customer_balance
SET balance = 7000
WHERE account_number = '1000012345';
-- accounnt
UPDATE accounts
SET balance = 7000
WHERE account_number = '1000012345';

-- Show All Views
SHOW CREATE VIEW customer_accounts;

-- . Delete a View
DROP VIEW customer_accounts;