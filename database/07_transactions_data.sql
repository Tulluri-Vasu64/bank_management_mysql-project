-- transacions
use bankmanagementsystem;
START TRANSACTION;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 1;

INSERT INTO transactions
(account_id, transaction_type, amount)
VALUES
(1, 'Deposit', 2000);

COMMIT;

START TRANSACTION;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 1;

ROLLBACK;


START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT withdrawal_point;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1;

ROLLBACK TO withdrawal_point;

COMMIT;


START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

SAVEPOINT sp1;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

RELEASE SAVEPOINT sp1;

COMMIT;
