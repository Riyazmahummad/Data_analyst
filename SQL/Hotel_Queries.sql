 Q1: For every user, get user_id and last booked room_no
SELECT u.user_id, b.room_no AS last_booked_room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE (u.user_id, b.booking_duration) IN (
    SELECT user_id, MAX(booking_duration)
    FROM bookings
    GROUP BY user_id
);

Q2: Get booking_id and total billing amount for bookings in November 2021
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE strftime("%Y-%M",b.booking_duration) = '2021-11'
GROUP BY b.booking_id;

Q3: Get bill_id and bill amount for bills in October 2021 with amount > 1000
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime("%Y-%m",bc.bill_date) ='2021-10'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

Q4: Most ordered and least ordered item of each month in 2021
WITH monthly_orders AS (
    SELECT 
        strftime("%Y-%m",bc.bill_date, '%Y-%m') AS month,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity,
        ROW_NUMBER() OVER (PARTITION BY strftime('%Y-%m',bc.bill_date) ORDER BY SUM(bc.item_quantity) DESC) AS rank_desc,
        ROW_NUMBER() OVER (PARTITION BY strfitme('%Y-%m',bc.bill_date) ORDER BY SUM(bc.item_quantity) ASC) AS rank_asc
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY strftime('%Y-%m',bc.bill_date), i.item_name
)
SELECT month,
    MAX(CASE WHEN rank_desc = 1 THEN item_name END) AS most_ordered_item,
    MAX(CASE WHEN rank_asc = 1 THEN item_name END) AS least_ordered_item
FROM monthly_orders
GROUP BY month;

Q5: Customers with second highest bill value of each month in 2021
WITH monthly_bills AS (
    SELECT 
        strftime('%Y-%m',bc.bill_date) AS month,
        b.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS bill_value,
        DENSE_RANK() OVER (PARTITION BY strftime('%Y-%m',bc.bill_date) ORDER BY SUM(bc.item_quantity * i.item_rate) DESC) AS bill_rank
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN users u ON b.user_id = u.user_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY strftime('%Y-%m',bc.bill_date), b.user_id, u.name
)
SELECT month, user_id, name, bill_value
FROM monthly_bills
WHERE bill_rank = 2;
