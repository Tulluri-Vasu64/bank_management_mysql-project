-- DML
INSERT INTO customers
(name, email, phone, address, date_of_birth)
VALUES
('Vasu', 'vasu@gmail.com', '9876543210', 'Hyderabad', '2003-05-10'),
('Ravi Kumar', 'ravi@gmail.com', '9876543211', 'Vijayawada', '2002-08-15'),
('Priya Sharma', 'priya@gmail.com', '9876543212', 'Bangalore', '2004-01-20'),
('Anil Kumar', 'anil@gmail.com', '9876543213', 'Chennai', '2001-11-05'),
('Sneha Reddy', 'sneha@gmail.com', '9876543214', 'Warangal', '2003-07-25');


INSERT INTO accounts
(customer_id, account_number, account_type, balance)
VALUES
(1, '1000012345', 'Savings', 5000.00),
(2, '1000012346', 'Savings', 10000.00),
(3, '1000012347', 'Current', 15000.00),
(4, '1000012348', 'Savings', 7500.00),
(5, '1000012349', 'Current', 20000.00);

INSERT INTO transactions
(account_id, transaction_type, amount)
VALUES
(1, 'Deposit', 5000.00),
(1, 'Deposit', 2000.00),
(1, 'Withdrawal', 1000.00),

(2, 'Deposit', 10000.00),
(2, 'Withdrawal', 2500.00),

(3, 'Deposit', 15000.00),
(3, 'Withdrawal', 5000.00),

(4, 'Deposit', 7500.00),

(5, 'Deposit', 20000.00),
(5, 'Withdrawal', 3000.00);



INSERT INTO branches
(branch_name, location, phone)
VALUES
('Hyderabad Main Branch', 'Hyderabad', '040-12345678'),
('Vijayawada Branch', 'Vijayawada', '0866-1234567'),
('Bangalore Branch', 'Bangalore', '080-12345678'),
('Chennai Branch', 'Chennai', '044-12345678'),
('Warangal Branch', 'Warangal', '0870-1234567');



INSERT INTO loans
(customer_id, loan_type, loan_amount, interest_rate, loan_status, loan_date)
VALUES
(1, 'Home Loan', 500000.00, 8.50, 'Active', '2026-01-15'),
(2, 'Personal Loan', 200000.00, 10.50, 'Active', '2026-02-10'),
(3, 'Car Loan', 800000.00, 9.00, 'Active', '2026-03-05'),
(4, 'Education Loan', 300000.00, 7.50, 'Active', '2026-01-20'),
(5, 'Business Loan', 1000000.00, 11.00, 'Pending', '2026-04-12');



INSERT INTO employees
(branch_id, name, email, phone, position)
VALUES
(1, 'Rajesh Kumar', 'rajesh@bank.com', '9000000001', 'Manager'),
(1, 'Suresh Reddy', 'suresh@bank.com', '9000000002', 'Cashier'),
(2, 'Kiran Kumar', 'kiran@bank.com', '9000000003', 'Manager'),
(3, 'Meena Sharma', 'meena@bank.com', '9000000004', 'Cashier'),
(4, 'Arun Kumar', 'arun@bank.com', '9000000005', 'Manager'),
(5, 'Divya Reddy', 'divya@bank.com', '9000000006', 'Cashier');