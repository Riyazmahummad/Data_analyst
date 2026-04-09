
 CREATE TABLE users(user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_duration DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);


INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City');
 SELECT * from users;

INSERT INTO bookings (booking_id, booking_duration, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 7:36:48', 'rm-bh9f-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q40', '2021-10-15 14:30:00', 'rm-xyz-123', '21wrcxuy-67erfn'),
('bk-11r2f-88kl', '2021-11-05 09:15:00', 'rm-abc-456', '21wrcxuy-67erfn');

 

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-w978-23u4', 'Butter Chicken', 250),
('itm-x123-y45z', 'Jeera Rice', 120);

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q408-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q304-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('lr-oyfo8-3qk4', 'bk-q034-q40', 'bl-34qhd-r7h8', '2021-10-20 12:05:37', 'itm-w978-23u4', 2),
('34qj-k3q4h-q34k', 'bk-11r2f-88kl', 'bl-99xyz-t456', '2021-11-10 18:30:00', 'itm-x123-y45z', 2); 
