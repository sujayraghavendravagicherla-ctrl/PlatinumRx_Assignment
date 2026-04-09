-- ============================================================
-- 02_Hotel_Queries.sql  (SQLite)
-- Hotel Management System - Query Solutions (Part A, Q1-Q5)
-- ============================================================
-- SQLite differences from MySQL:
--   YEAR(col)  → strftime('%Y', col)
--   MONTH(col) → strftime('%m', col)  (zero-padded: '01'..'12')
--   VARCHAR    → TEXT
--   DECIMAL    → REAL
-- ============================================================


-- ============================================================
-- Q1: For every user, get user_id and last booked room_no
-- ============================================================

SELECT
    u.user_id,
    b.room_no AS last_booked_room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(b2.booking_date)
    FROM bookings b2
    WHERE b2.user_id = u.user_id
);

-- Window function alternative (SQLite 3.25+):
/*
SELECT user_id, room_no AS last_booked_room_no
FROM (
    SELECT
        user_id,
        room_no,
        ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) AS rn
    FROM bookings
)
WHERE rn = 1;
*/


-- ============================================================
-- Q2: booking_id and total billing for November 2021 bookings
-- ============================================================

SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i                ON bc.item_id   = i.item_id
WHERE strftime('%Y', b.booking_date) = '2021'
  AND strftime('%m', b.booking_date) = '11'
GROUP BY b.booking_id;


-- ============================================================
-- Q3: bill_id and amount of October 2021 bills where amount > 1000
-- ============================================================

SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
  AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


-- ============================================================
-- Q4: Most and least ordered item per month in 2021
-- ============================================================

WITH monthly_item_totals AS (
    SELECT
        CAST(strftime('%m', bc.bill_date) AS INTEGER) AS month_num,
        i.item_name,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%m', bc.bill_date), i.item_name
),
ranked AS (
    SELECT
        month_num,
        item_name,
        total_qty,
        RANK() OVER (PARTITION BY month_num ORDER BY total_qty DESC) AS rank_desc,
        RANK() OVER (PARTITION BY month_num ORDER BY total_qty ASC)  AS rank_asc
    FROM monthly_item_totals
)
SELECT
    month_num,
    MAX(CASE WHEN rank_desc = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rank_asc  = 1 THEN item_name END) AS least_ordered_item
FROM ranked
WHERE rank_desc = 1 OR rank_asc = 1
GROUP BY month_num
ORDER BY month_num;


-- ============================================================
-- Q5: Customer with 2nd highest bill per month in 2021
-- ============================================================

WITH monthly_user_bills AS (
    SELECT
        CAST(strftime('%m', bc.bill_date) AS INTEGER) AS month_num,
        b.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u    ON b.user_id     = u.user_id
    JOIN items i    ON bc.item_id    = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%m', bc.bill_date), b.user_id, u.name
),
ranked_bills AS (
    SELECT
        month_num,
        user_id,
        name,
        total_bill,
        DENSE_RANK() OVER (PARTITION BY month_num ORDER BY total_bill DESC) AS bill_rank
    FROM monthly_user_bills
)
SELECT
    month_num,
    user_id,
    name,
    total_bill AS second_highest_bill
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY month_num;