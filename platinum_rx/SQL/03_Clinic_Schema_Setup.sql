PRAGMA foreign_keys = ON;

-- TABLE: clinics
CREATE TABLE IF NOT EXISTS clinics (
    cid         TEXT PRIMARY KEY,
    clinic_name TEXT,
    city        TEXT,
    state       TEXT,
    country     TEXT
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'HealthPlus Clinic', 'Mumbai',    'Maharashtra', 'India'),
('cnc-0100002', 'CareFirst Clinic',  'Pune',      'Maharashtra', 'India'),
('cnc-0100003', 'WellNest Clinic',   'Hyderabad', 'Telangana',   'India'),
('cnc-0100004', 'MedPoint Clinic',   'Warangal',  'Telangana',   'India'),
('cnc-0100005', 'QuickHeal Clinic',  'Bangalore', 'Karnataka',   'India');

-- TABLE: customer
CREATE TABLE IF NOT EXISTS customer (
    uid    TEXT PRIMARY KEY,
    name   TEXT,
    mobile TEXT
);

INSERT INTO customer (uid, name, mobile) VALUES
('cust-0001', 'Jon Doe',      '9800000001'),
('cust-0002', 'Mary Jane',    '9800000002'),
('cust-0003', 'Peter Parker', '9800000003'),
('cust-0004', 'Tony Stark',   '9800000004'),
('cust-0005', 'Bruce Wayne',  '9800000005');

-- TABLE: clinic_sales
CREATE TABLE IF NOT EXISTS clinic_sales (
    oid          TEXT PRIMARY KEY,
    uid          TEXT,
    cid          TEXT,
    amount       REAL,
    datetime     TEXT,
    sales_channel TEXT,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00101', 'cust-0001', 'cnc-0100001', 24999, '2021-01-10 10:00:00', 'online'),
('ord-00100-00102', 'cust-0002', 'cnc-0100001', 15000, '2021-01-15 11:00:00', 'offline'),
('ord-00100-00103', 'cust-0003', 'cnc-0100002', 8000,  '2021-02-10 09:00:00', 'online'),
('ord-00100-00104', 'cust-0001', 'cnc-0100002', 12000, '2021-02-20 14:00:00', 'referral'),
('ord-00100-00105', 'cust-0004', 'cnc-0100003', 30000, '2021-03-05 08:00:00', 'online'),
('ord-00100-00106', 'cust-0005', 'cnc-0100003', 5000,  '2021-03-15 15:00:00', 'offline'),
('ord-00100-00107', 'cust-0002', 'cnc-0100004', 20000, '2021-04-01 10:00:00', 'online'),
('ord-00100-00108', 'cust-0003', 'cnc-0100004', 18000, '2021-04-20 13:00:00', 'referral'),
('ord-00100-00109', 'cust-0001', 'cnc-0100005', 45000, '2021-05-05 09:30:00', 'online'),
('ord-00100-00110', 'cust-0004', 'cnc-0100005', 7500,  '2021-05-18 16:00:00', 'offline'),
('ord-00100-00111', 'cust-0001', 'cnc-0100001', 32000, '2021-06-10 11:00:00', 'online'),
('ord-00100-00112', 'cust-0005', 'cnc-0100002', 9000,  '2021-07-22 10:00:00', 'referral'),
('ord-00100-00113', 'cust-0002', 'cnc-0100003', 11000, '2021-08-08 12:00:00', 'online'),
('ord-00100-00114', 'cust-0003', 'cnc-0100003', 6500,  '2021-09-15 14:00:00', 'offline'),
('ord-00100-00115', 'cust-0004', 'cnc-0100001', 28000, '2021-10-10 09:00:00', 'online'),
('ord-00100-00116', 'cust-0005', 'cnc-0100004', 15500, '2021-11-05 10:00:00', 'referral'),
('ord-00100-00117', 'cust-0001', 'cnc-0100005', 22000, '2021-12-01 11:00:00', 'online'),
('ord-00100-00118', 'cust-0002', 'cnc-0100005', 13000, '2021-12-20 15:00:00', 'offline');

-- TABLE: expenses
CREATE TABLE IF NOT EXISTS expenses (
    eid         TEXT PRIMARY KEY,
    cid         TEXT,
    description TEXT,
    amount      REAL,
    datetime    TEXT,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00101', 'cnc-0100001', 'first-aid supplies',    557,   '2021-01-05 07:36:48'),
('exp-0100-00102', 'cnc-0100001', 'staff salaries',        8000,  '2021-01-31 18:00:00'),
('exp-0100-00103', 'cnc-0100002', 'rent',                  5000,  '2021-02-01 09:00:00'),
('exp-0100-00104', 'cnc-0100002', 'medicines',             2000,  '2021-02-15 10:00:00'),
('exp-0100-00105', 'cnc-0100003', 'equipment',             12000, '2021-03-10 11:00:00'),
('exp-0100-00106', 'cnc-0100003', 'utilities',             1500,  '2021-03-20 12:00:00'),
('exp-0100-00107', 'cnc-0100004', 'staff salaries',        7000,  '2021-04-30 18:00:00'),
('exp-0100-00108', 'cnc-0100004', 'cleaning',              500,   '2021-04-10 08:00:00'),
('exp-0100-00109', 'cnc-0100005', 'medicines',             3000,  '2021-05-12 09:00:00'),
('exp-0100-00110', 'cnc-0100005', 'staff salaries',        9000,  '2021-05-31 18:00:00'),
('exp-0100-00111', 'cnc-0100001', 'rent',                  6000,  '2021-06-01 09:00:00'),
('exp-0100-00112', 'cnc-0100002', 'utilities',             800,   '2021-07-15 11:00:00'),
('exp-0100-00113', 'cnc-0100003', 'first-aid supplies',    400,   '2021-08-05 10:00:00'),
('exp-0100-00114', 'cnc-0100003', 'equipment maintenance', 2500,  '2021-09-20 14:00:00'),
('exp-0100-00115', 'cnc-0100001', 'medicines',             3500,  '2021-10-08 09:00:00'),
('exp-0100-00116', 'cnc-0100004', 'rent',                  4500,  '2021-11-01 09:00:00'),
('exp-0100-00117', 'cnc-0100005', 'staff salaries',        9500,  '2021-12-31 18:00:00'),
('exp-0100-00118', 'cnc-0100005', 'cleaning',              600,   '2021-12-10 08:00:00');