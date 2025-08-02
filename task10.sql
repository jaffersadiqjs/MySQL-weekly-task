-- Accounts with no transactions
SELECT a.account_id, a.account_type, a.customer_id
FROM accounts a
LEFT JOIN transactions t ON t.account_id = a.account_id
WHERE t.transaction_id IS NULL;

-- Account + customer info
SELECT c.customer_id, c.name, a.account_id, a.balance
FROM customers c
JOIN accounts a ON a.customer_id = c.customer_id;

-- Total deposits per customer
SELECT c.customer_id, c.name, SUM(t.amount) AS total_deposits
FROM customers c
JOIN accounts a ON a.customer_id = c.customer_id
JOIN transactions t ON t.account_id = a.account_id AND t.type='deposit'
GROUP BY c.customer_id, c.name;

-- Risk-level by balance
SELECT account_id, balance,
       CASE
         WHEN balance >= 100000 THEN 'Low Risk'
         WHEN balance >= 50000 THEN 'Medium Risk'
         ELSE 'High Risk'
       END AS risk_level
FROM accounts;

-- Daily balance change summary (subquery in FROM)
SELECT daily.account_id, daily.txn_date,
       SUM(daily.amount) AS daily_change
FROM (
  SELECT account_id, DATE(txn_date) AS txn_date, amount
  FROM transactions
) AS daily
GROUP BY daily.account_id, daily.txn_date;

-- Combine savings and current statements
SELECT * FROM account_statements WHERE account_type='savings'
UNION ALL
SELECT * FROM account_statements WHERE account_type='current';
