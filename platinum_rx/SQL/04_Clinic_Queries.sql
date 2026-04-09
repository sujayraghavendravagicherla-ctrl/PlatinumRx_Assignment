-- ============================================================
-- 04_Clinic_Queries.sql  (SQLite)
-- Clinic Management System - Query Solutions (Part B, Q1-Q5)
-- ============================================================
-- SQLite differences from MySQL:
--   YEAR(col)        → strftime('%Y', col)
--   MONTH(col)       → strftime('%m', col)  (zero-padded '01'..'12')
--   SET @var         → not supported; values are hardcoded below
--   FULL OUTER JOIN  → not supported; replaced with UNION approach
-- ============================================================
-- Change '2021' and '03' below to query different year/month.
-- Month must be zero-padded: Jan='01', Feb='02' ... Dec='12'
-- ============================================================


-- ============================================================
-- Q1: Revenue from each sales channel in a given year
-- ============================================================

SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel
ORDER BY total_revenue DESC;


-- ============================================================
-- Q2: Top 10 most valuable customers for a given year
-- ============================================================

SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE strftime('%Y', cs.datetime) = '2021'
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- ============================================================
-- Q3: Month-wise revenue, expense, profit, status for a given year
-- ============================================================
-- SQLite has no FULL OUTER JOIN, so we use a UNION of all months
-- from both tables and then LEFT JOIN each side.

WITH monthly_revenue AS (
    SELECT
        strftime('%m', datetime)        AS month_num,
        SUM(amount)                     AS total_revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
),
monthly_expense AS (
    SELECT
        strftime('%m', datetime)        AS month_num,
        SUM(amount)                     AS total_expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY strftime('%m', datetime)
),
all_months AS (
    SELECT month_num FROM monthly_revenue
    UNION
    SELECT month_num FROM monthly_expense
)
SELECT
    CAST(am.month_num AS INTEGER)               AS month_num,
    COALESCE(r.total_revenue, 0)                AS revenue,
    COALESCE(e.total_expense, 0)                AS expense,
    COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0) AS profit,
    CASE
        WHEN COALESCE(r.total_revenue, 0) - COALESCE(e.total_expense, 0) > 0
        THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM all_months am
LEFT JOIN monthly_revenue r ON am.month_num = r.month_num
LEFT JOIN monthly_expense  e ON am.month_num = e.month_num
ORDER BY am.month_num;


-- ============================================================
-- Q4: For each city, most profitable clinic for a given month
-- ============================================================

WITH clinic_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
      AND strftime('%m', datetime) = '03'
    GROUP BY cid
),
clinic_expense AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
      AND strftime('%m', datetime) = '03'
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.city,
        COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_revenue r ON cl.cid = r.cid
    LEFT JOIN clinic_expense e ON cl.cid = e.cid
),
ranked AS (
    SELECT
        city,
        cid,
        clinic_name,
        profit,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, clinic_name, profit AS highest_profit
FROM ranked
WHERE rnk = 1
ORDER BY city;


-- ============================================================
-- Q5: For each state, second least profitable clinic for a given month
-- ============================================================

WITH clinic_revenue AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
      AND strftime('%m', datetime) = '03'
    GROUP BY cid
),
clinic_expense AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
      AND strftime('%m', datetime) = '03'
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.cid,
        cl.clinic_name,
        cl.state,
        COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_revenue r ON cl.cid = r.cid
    LEFT JOIN clinic_expense e ON cl.cid = e.cid
),
ranked AS (
    SELECT
        state,
        cid,
        clinic_name,
        profit,
        DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT state, cid, clinic_name, profit AS second_least_profit
FROM ranked
WHERE rnk = 2
ORDER BY state;