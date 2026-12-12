-- Trigger After Deposit
INSERT INTO transactions
(account_id, transaction_type, amount)
VALUES
(1, 'Deposit', 2000);

-- Trigger After Withdrawal
DELIMITER //

CREATE TRIGGER after_withdrawal
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    IF NEW.transaction_type = 'Withdrawal' THEN
        UPDATE accounts
        SET balance = balance - NEW.amount
        WHERE account_id = NEW.account_id;
    END IF;
END //

DELIMITER ;

-- important: Don't Create Both Triggers
DROP TRIGGER IF EXISTS after_deposit;
DROP TRIGGER IF EXISTS after_withdrawal;

-- Test Deposit Trigger
SELECT *
FROM accounts
WHERE account_id = 1;
