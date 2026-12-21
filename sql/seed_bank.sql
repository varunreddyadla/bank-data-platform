-- seed_bank.sql : a tiny practice bank for week 1
CREATE OR REPLACE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   VARCHAR,
    city        VARCHAR,
    joined_on   DATE
);
INSERT INTO customers VALUES
 (1, 'Asha Patel', 'Richmond', '2021-03-14'),
 (2, 'Ben Carter', 'McLean',   '2022-07-01'),
 (3, 'Chen Wei',   'Plano',    '2020-11-23'),
 (4, 'Dana Lopez', 'Richmond', '2023-01-09'),
 (5, 'Eli Brooks', 'Plano',    '2024-05-30');

CREATE OR REPLACE TABLE accounts (
    account_id   INTEGER PRIMARY KEY,
    customer_id  INTEGER,
    account_type VARCHAR,
    opened_on    DATE,
    status       VARCHAR
);
INSERT INTO accounts VALUES
 (101, 1, 'checking',    '2021-03-14', 'open'),
 (102, 1, 'savings',     '2021-04-02', 'open'),
 (103, 2, 'checking',    '2022-07-01', 'open'),
 (104, 3, 'credit_card', '2020-12-01', 'open'),
 (105, 3, 'checking',    '2020-11-23', 'closed'),
 (106, 4, 'checking',    '2023-01-09', 'open');

-- amount: negative = money out (debit), positive = money in (credit)
CREATE OR REPLACE TABLE transactions (
    txn_id     INTEGER PRIMARY KEY,
    account_id INTEGER,
    txn_ts     TIMESTAMP,
    amount     DECIMAL(10,2),
    merchant   VARCHAR,
    category   VARCHAR
);
INSERT INTO transactions VALUES
 (1001, 101, '2026-12-01 09:15', -54.20,  'Kroger',    'groceries'),
 (1002, 101, '2026-12-01 18:40', -12.50,  'Starbucks', 'coffee'),
 (1003, 101, '2026-12-02 08:00', 2500.00, 'Payroll',   'income'),
 (1004, 102, '2026-12-02 08:05', 500.00,  'Transfer',  'transfer'),
 (1005, 103, '2026-12-03 12:30', -89.99,  'Amazon',    'shopping'),
 (1006, 103, '2026-12-03 12:31', -89.99,  'Amazon',    'shopping'),
 (1007, 104, '2026-12-04 20:10', -230.00, 'Delta',     'travel'),
 (1008, 104, '2026-12-05 21:00', -15.75,  'Uber',      'transport'),
 (1009, 106, '2026-12-05 09:30', -40.00,  'Shell',     'fuel'),
 (1010, 106, '2026-12-06 10:00', 1800.00, 'Payroll',   'income'),
 (1011, 101, '2026-12-06 13:20', -23.10,  'Chipotle',  'dining'),
 (1012, 103, '2026-12-07 07:45', -4.75,   'Starbucks', 'coffee'),
 (1013, 104, '2026-12-07 22:15', -560.00, 'BestBuy',   'shopping'),
 (1014, 106, '2026-12-08 19:00', -72.30,  'Kroger',    'groceries'),
 (1015, 101, '2026-12-08 19:05', -8.99,   'Netflix',   'subscriptions');