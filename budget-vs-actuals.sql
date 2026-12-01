-- Budget vs. actuals by grant and activity
-- Purpose: the donor report most NGOs prepare every quarter.
-- It compares the approved budget for each activity with what was actually spent,
-- and shows the remaining balance and the percentage executed.
-- Tables and data are generic examples.

-- 1. Approved budget per grant and activity
CREATE TABLE budget (
    grant_code     VARCHAR(20),
    activity_code  VARCHAR(20),
    budget_line    VARCHAR(50),   -- e.g. Personnel, Supplies, Travel
    amount_usd     DECIMAL(12,2)
);

-- 2. Actual expenses posted in the general ledger
CREATE TABLE actuals (
    transaction_id INT,
    grant_code     VARCHAR(20),
    activity_code  VARCHAR(20),
    budget_line    VARCHAR(50),
    incurred_date  DATE,
    amount_usd     DECIMAL(12,2)
);

-- 3. Report: budget, spent, balance and % executed by grant and activity
SELECT
    b.grant_code,
    b.activity_code,
    SUM(b.amount_usd)                               AS budget_usd,
    COALESCE(a.spent_usd, 0)                        AS spent_usd,
    SUM(b.amount_usd) - COALESCE(a.spent_usd, 0)    AS balance_usd,
    ROUND(100.0 * COALESCE(a.spent_usd, 0)
          / NULLIF(SUM(b.amount_usd), 0), 1)        AS pct_executed
FROM budget b
LEFT JOIN (
    SELECT grant_code, activity_code, SUM(amount_usd) AS spent_usd
    FROM actuals
    GROUP BY grant_code, activity_code
) a
  ON  a.grant_code    = b.grant_code
  AND a.activity_code = b.activity_code
GROUP BY b.grant_code, b.activity_code, a.spent_usd
ORDER BY b.grant_code, b.activity_code;

-- 4. Control check: expenses charged to an activity that has no budget
--    (these are usually coding errors to fix before sending the report)
SELECT a.*
FROM actuals a
LEFT JOIN budget b
  ON  b.grant_code    = a.grant_code
  AND b.activity_code = a.activity_code
WHERE b.grant_code IS NULL;
