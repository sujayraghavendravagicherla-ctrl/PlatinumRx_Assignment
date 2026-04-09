# PlatinumRx Data Analyst Assignment

## Approach & Assumptions

---

## Phase 1: SQL Proficiency

### Part A — Hotel Management System

**Schema used:** `users`, `bookings`, `booking_commercials`, `items`

| Q# | Question | Approach |
|----|----------|----------|
| Q1 | Last booked room per user | Correlated subquery using `MAX(booking_date)` per user; window-function alternative also provided |
| Q2 | Total billing for November 2021 bookings | Three-way JOIN (bookings → booking_commercials → items), filter `MONTH=11 AND YEAR=2021`, then `SUM(quantity × rate)` grouped by booking |
| Q3 | Bills in October 2021 with amount > 1000 | Aggregate per `bill_id`, filter by `MONTH=10 AND YEAR=2021`, use `HAVING SUM > 1000` |
| Q4 | Most/least ordered item per month in 2021 | CTE to sum quantities per month+item; `RANK()` window function applied both ASC and DESC, then pivot in outer query |
| Q5 | Customer with 2nd highest bill per month | CTE to total spend per user per month; `DENSE_RANK() DESC` to find rank = 2 |

### Part B — Clinic Management System

**Schema used:** `clinics`, `customer`, `clinic_sales`, `expenses`

| Q# | Question | Approach |
|----|----------|----------|
| Q1 | Revenue by sales channel (given year) | `GROUP BY sales_channel` + `SUM(amount)`, filtered by year |
| Q2 | Top 10 most valuable customers | JOIN customer + clinic_sales, `SUM(amount)` per customer, `ORDER BY DESC LIMIT 10` |
| Q3 | Month-wise revenue, expense, profit, status | Two CTEs (revenue & expense aggregated by month), UNION-based FULL OUTER JOIN for MySQL compatibility, `profit = revenue - expense` |
| Q4 | Most profitable clinic per city (given month) | Two CTEs for revenue & expense, JOIN to clinics, `RANK() OVER (PARTITION BY city ORDER BY profit DESC)`, pick rank=1 |
| Q5 | 2nd least profitable clinic per state | Same as Q4 but `DENSE_RANK() ASC` and pick rank=2 |

**Assumptions:**
- "Given year/month" is parameterised via `SET @given_year` and `@given_month` at the top of the file.
- MySQL 8+ (or PostgreSQL) is used for window function support.
- For MySQL, `FULL OUTER JOIN` in Q3 is replaced with a `UNION` approach.

---

## Phase 2: Spreadsheet Proficiency

**File:** `Spreadsheets/Ticket_Analysis.xlsx`  
Two sheets: **ticket** and **feedbacks**

### Q1 — Populate `ticket_created_at` in feedbacks

- **Key column:** `cms_id` (present in both sheets)
- **Formula in feedbacks sheet** (e.g., cell D2):

```excel
=VLOOKUP(A2, ticket!$E:$B, 2, FALSE)
```

> Explanation: Look up `cms_id` (column A of feedbacks) inside the ticket sheet's column E, return the value from column B (`created_at`). Use FALSE for exact match.

Or with INDEX-MATCH (more robust):
```excel
=INDEX(ticket!$B:$B, MATCH(A2, ticket!$E:$E, 0))
```

### Q2 — Outlet-wise count of tickets created AND closed on:

#### a) Same Day
- Helper column in ticket sheet: **"Same Day?"**
```excel
=INT(B2) = INT(C2)
```
Where B2 = `created_at`, C2 = `closed_at`. `INT()` strips the time portion, leaving just the date serial number. This returns TRUE/FALSE.

- Count per outlet using COUNTIFS:
```excel
=COUNTIFS(ticket!$D:$D, outlet_id, ticket!$[SameDay_col]:$[SameDay_col], TRUE)
```
Or use a **Pivot Table**: rows = `outlet_id`, values = COUNTIF of "Same Day?" = TRUE.

#### b) Same Hour of the Same Day
- Helper column: **"Same Hour?"**
```excel
=AND(INT(B2)=INT(C2), HOUR(B2)=HOUR(C2))
```
This checks both same date AND same hour.

- Count per outlet similarly using COUNTIFS or Pivot Table on the "Same Hour?" column.

---

## Phase 3: Python Proficiency

### Task 1 — Time Converter (`01_Time_Converter.py`)

```python
hours          = total_minutes // 60   # integer division
remaining_mins = total_minutes % 60    # modulo
```

**Edge cases handled:**
- Exactly 0 minutes → "0 minutes"
- Exactly 60 minutes → "1 hr 0 minutes"
- Values less than 60 → shown as minutes only
- Negative or non-numeric input → returns error message

### Task 2 — Remove Duplicates (`02_Remove_Duplicates.py`)

Uses a `for` loop + membership check (`not in`):

```python
result = ""
for char in input_string:
    if char not in result:
        result += char
```

**Key property:** Preserves the first occurrence of each character. Case-sensitive (e.g., 'P' ≠ 'p').

---

## File Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
└── README.md
```