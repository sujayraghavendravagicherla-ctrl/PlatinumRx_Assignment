PRAGMA foreign_keys = ON;

-- TABLE: users
CREATE TABLE IF NOT EXISTS users (
    user_id TEXT PRIMARY KEY,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe',   '9700000001', 'john.doe@example.com',   '10, Street A, City X'),
('21wrcxuy-67ergm', 'Jane Smith', '9700000002', 'jane.smith@example.com', '20, Street B, City Y'),
('21wrcxuy-67erhn', 'Alice Ray',  '9700000003', 'alice.ray@example.com',  '30, Street C, City Z'),
('21wrcxuy-67erin', 'Bob Kumar',  '9700000004', 'bob.kumar@example.com',  '40, Street D, City W');

-- TABLE: bookings
CREATE TABLE IF NOT EXISTS bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-09f3e-96hj', '2021-10-05 09:00:00', 'rm-bhf9-aerjn', '21wrcxuy-67ergm'),
('bk-09f3e-97hj', '2021-11-01 10:30:00', 'rm-xz01-q001',  '21wrcxuy-67erfn'),
('bk-09f3e-98hj', '2021-11-15 14:00:00', 'rm-xz02-q002',  '21wrcxuy-67erhn'),
('bk-09f3e-99hj', '2021-10-20 08:00:00', 'rm-xz03-q003',  '21wrcxuy-67erin'),
('bk-09f3e-100j', '2021-11-25 11:00:00', 'rm-xz04-q004',  '21wrcxuy-67ergm');

-- TABLE: items
CREATE TABLE IF NOT EXISTS items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT,
    item_rate REAL
);

INSERT INTO items VALUES
('itm-a9e8-q8fu',  'Tawa Paratha',  18.00),
('itm-a07vh-aer8', 'Mix Veg',       89.00),
('itm-w978-23u4',  'Paneer Butter', 150.00),
('itm-b123-zz01',  'Dal Tadka',     75.00),
('itm-b124-zz02',  'Butter Naan',   30.00),
('itm-b125-zz03',  'Mango Lassi',   60.00);

-- TABLE: booking_commercials
CREATE TABLE IF NOT EXISTS booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO booking_commercials VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu',  3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4','bk-09f3e-95hj', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4',  2),

('oc01-xxxx-0001',  'bk-09f3e-96hj', 'bl-oct01-001',  '2021-10-05 13:00:00', 'itm-a9e8-q8fu',  5),
('oc01-xxxx-0002',  'bk-09f3e-96hj', 'bl-oct01-001',  '2021-10-05 13:00:00', 'itm-b123-zz01',  3),
('oc01-xxxx-0003',  'bk-09f3e-96hj', 'bl-oct01-002',  '2021-10-06 08:00:00', 'itm-w978-23u4',  4),
('oc01-xxxx-0004',  'bk-09f3e-96hj', 'bl-oct01-002',  '2021-10-06 08:00:00', 'itm-b124-zz02',  6),
('oc01-xxxx-0005',  'bk-09f3e-96hj', 'bl-oct01-003',  '2021-10-07 09:00:00', 'itm-b125-zz03', 10),

('oc02-xxxx-0001',  'bk-09f3e-99hj', 'bl-oct02-001',  '2021-10-20 10:00:00', 'itm-a07vh-aer8', 8),
('oc02-xxxx-0002',  'bk-09f3e-99hj', 'bl-oct02-001',  '2021-10-20 10:00:00', 'itm-w978-23u4',  2),
('oc02-xxxx-0003',  'bk-09f3e-99hj', 'bl-oct02-002',  '2021-10-21 11:00:00', 'itm-b123-zz01',  4),

('nv01-xxxx-0001',  'bk-09f3e-97hj', 'bl-nov01-001',  '2021-11-01 12:00:00', 'itm-a9e8-q8fu',  10),
('nv01-xxxx-0002',  'bk-09f3e-97hj', 'bl-nov01-001',  '2021-11-01 12:00:00', 'itm-a07vh-aer8',  5),
('nv01-xxxx-0003',  'bk-09f3e-97hj', 'bl-nov01-002',  '2021-11-02 09:00:00', 'itm-w978-23u4',   3),

('nv02-xxxx-0001',  'bk-09f3e-98hj', 'bl-nov02-001',  '2021-11-15 13:30:00', 'itm-b124-zz02',  7),
('nv02-xxxx-0002',  'bk-09f3e-98hj', 'bl-nov02-001',  '2021-11-15 13:30:00', 'itm-b125-zz03',  4),
('nv02-xxxx-0003',  'bk-09f3e-98hj', 'bl-nov02-002',  '2021-11-16 08:00:00', 'itm-w978-23u4',   6),

('nv03-xxxx-0001',  'bk-09f3e-100j', 'bl-nov03-001',  '2021-11-25 14:00:00', 'itm-a07vh-aer8',  3),
('nv03-xxxx-0002',  'bk-09f3e-100j', 'bl-nov03-001',  '2021-11-25 14:00:00', 'itm-b123-zz01',   2);