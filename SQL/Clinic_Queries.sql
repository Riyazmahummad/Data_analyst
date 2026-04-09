-- Q1: Revenue from each sales channel in a given year (2021)
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

-- Q2: Top 10 most valuable customers for 2021
SELECT 
    c.uid,
    c.name,
    SUM(s.amount) AS total_spent
FROM customer c
JOIN clinic_sales s ON c.uid = s.uid
WHERE YEAR(s.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: Month-wise revenue, expense, profit, status for 2021
WITH monthly_revenue AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
),
monthly_expenses AS (
    SELECT 
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
)
SELECT 
    COALESCE(r.month, e.month) AS month,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE 
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0 THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expenses e ON r.month = e.month
UNION
SELECT 
    e.month, COALESCE(r.revenue, 0), e.expense, 
    COALESCE(r.revenue, 0) - e.expense,
    CASE WHEN COALESCE(r.revenue, 0) - e.expense > 0 THEN 'Profitable' ELSE 'Not-Profitable' END
FROM monthly_expenses e
LEFT JOIN monthly_revenue r ON e.month = r.month
WHERE r.month IS NULL;

-- Q4: For each city, most profitable clinic for a given month (November 2021)
WITH clinic_profit AS (
    SELECT 
        cl.city,
        cl.cid,
        cl.clinic_name,
        SUM(s.amount) AS revenue,
        COALESCE(SUM(e.amount), 0) AS expense,
        SUM(s.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        ROW_NUMBER() OVER (PARTITION BY cl.city ORDER BY (SUM(s.amount) - COALESCE(SUM(e.amount), 0)) DESC) AS profit_rank
    FROM clinics cl
    LEFT JOIN clinic_sales s ON cl.cid = s.cid AND MONTH(s.datetime) = 11 AND YEAR(s.datetime) = 2021
    LEFT JOIN expenses e ON cl.cid = e.cid AND MONTH(e.datetime) = 11 AND YEAR(e.datetime) = 2021
    GROUP BY cl.city, cl.cid, cl.clinic_name
)
SELECT city, clinic_name, profit
FROM clinic_profit
WHERE profit_rank = 1;

-- Q5: For each state, second least profitable clinic for a given month (November 2021)
WITH state_clinic_profit AS (
    SELECT 
        cl.state,
        cl.cid,
        cl.clinic_name,
        SUM(s.amount) AS revenue,
        COALESCE(SUM(e.amount), 0) AS expense,
        SUM(s.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        DENSE_RANK() OVER (PARTITION BY cl.state ORDER BY (SUM(s.amount) - COALESCE(SUM(e.amount), 0)) ASC) AS profit_rank_asc
    FROM clinics cl
    LEFT JOIN clinic_sales s ON cl.cid = s.cid AND MONTH(s.datetime) = 11 AND YEAR(s.datetime) = 2021
    LEFT JOIN expenses e ON cl.cid = e.cid AND MONTH(e.datetime) = 11 AND YEAR(e.datetime) = 2021
    GROUP BY cl.state, cl.cid, cl.clinic_name
)
SELECT state, clinic_name, profit
FROM state_clinic_profit
WHERE profit_rank_asc = 2;
