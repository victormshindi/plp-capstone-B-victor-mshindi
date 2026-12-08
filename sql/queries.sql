-- =========================================================
-- MOBILE MONEY TRANSACTION RISK & MONITORING
-- Five analytical SQL queries
-- =========================================================

-- QUERY 1: Overall transaction and fraud KPIs
SELECT
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_transaction_value,
    AVG(amount) AS average_transaction_amount,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / COUNT(*), 4) AS fraud_rate_percentage,
    SUM(CASE WHEN isFlaggedFraud = 1 THEN 1 ELSE 0 END)
        AS flagged_transactions,
    SUM(CASE WHEN isFlaggedFraud = 1 AND isFraud = 1
        THEN 1 ELSE 0 END) AS correctly_flagged_fraud
FROM transactions;


-- QUERY 2: Fraud risk by transaction type
-- HAVING filters categories with at least one fraud transaction.
SELECT
    type,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / COUNT(*), 4)
        AS fraud_rate_percentage,
    SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END)
        AS fraud_transaction_value
FROM transactions
GROUP BY type
HAVING SUM(isFraud) > 0
ORDER BY fraud_rate_percentage DESC;


-- QUERY 3: Transaction activity by origin account type
-- INNER JOIN connects transactions to the accounts table.
SELECT
    a.account_type,
    t.type AS transaction_type,
    COUNT(*) AS transaction_count,
    SUM(t.amount) AS total_transaction_value,
    SUM(t.isFraud) AS fraud_count
FROM transactions AS t
INNER JOIN accounts AS a
    ON t.origin_account_id = a.account_id
GROUP BY a.account_type, t.type
ORDER BY transaction_count DESC;


-- QUERY 4: Fraud trend and rolling 24-step average
-- Window function calculates a rolling average by simulation step.
WITH step_summary AS (
    SELECT
        step,
        COUNT(*) AS total_transactions,
        SUM(isFraud) AS fraud_transactions,
        ROUND(100.0 * SUM(isFraud) / COUNT(*), 4)
            AS fraud_rate_percentage
    FROM transactions
    GROUP BY step
)
SELECT
    step,
    total_transactions,
    fraud_transactions,
    fraud_rate_percentage,
    ROUND(
        AVG(fraud_rate_percentage) OVER (
            ORDER BY step
            ROWS BETWEEN 23 PRECEDING AND CURRENT ROW
        ), 4
    ) AS rolling_24_step_fraud_rate
FROM step_summary
ORDER BY step;


-- QUERY 5: Fraud analysis by transaction amount band
SELECT
    CASE
        WHEN amount <= 10000 THEN '0-10K'
        WHEN amount <= 100000 THEN '10K-100K'
        WHEN amount <= 1000000 THEN '100K-1M'
        ELSE 'Above 1M'
    END AS amount_band,
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / COUNT(*), 4)
        AS fraud_rate_percentage,
    SUM(CASE WHEN isFraud = 1 THEN amount ELSE 0 END)
        AS fraud_transaction_value
FROM transactions
GROUP BY amount_band
ORDER BY
    CASE amount_band
        WHEN '0-10K' THEN 1
        WHEN '10K-100K' THEN 2
        WHEN '100K-1M' THEN 3
        ELSE 4
    END;
