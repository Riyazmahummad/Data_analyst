 -- Clinics Table
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

-- Customer Table
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

-- Clinic Sales Table
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Expenses Table
CREATE TABLE expenses (
    oid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- Sample Data for clinics
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ Clinic', 'Lorem', 'Ipsum', 'Dolor'),
('cnc-0100002', 'ABC Wellness', 'Springfield', 'Illinois', 'USA'),
('cnc-0100003', 'MediCare Plus', 'Shelbyville', 'Illinois', 'USA');

-- sample data for customer 
INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('cust-002', 'Jane Smith', '98XXXXXXXX'),
('cust-003', 'Bob Johnson', '99XXXXXXXX');

-- sample data for clinic_sales
INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'cust-002', 'cnc-0100002', 15000, '2021-10-15 14:30:00', 'online'),
('ord-00100-00102', 'cust-003', 'cnc-0100003', 32000, '2021-11-20 09:45:00', 'sodat');

-- sample data for expenses
INSERT INTO expenses (oid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 7:36:48'),
('exp-0100-00101', 'cnc-0100002', 'rent', 5000, '2021-10-01 00:00:00'),
('exp-0100-00102', 'cnc-0100003', 'staff salary', 10000, '2021-11-01 00:00:00');