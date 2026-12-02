SHOW TABLES;
-- 1.total count from customers:
SELECT 'customers' AS table_name, COUNT(*) AS total FROM customers
UNION ALL
SELECT 'vehicles', COUNT(*) FROM vehicles
UNION ALL
SELECT 'locations', COUNT(*) FROM locations
UNION ALL
SELECT 'charging_stations', COUNT(*) FROM charging_stations
UNION ALL
SELECT 'charging_points', COUNT(*) FROM charging_points
UNION ALL
SELECT 'charger_types', COUNT(*) FROM charger_types
UNION ALL
SELECT 'bookings', COUNT(*) FROM bookings
UNION ALL
SELECT 'charging_sessions', COUNT(*) FROM charging_sessions
UNION ALL
SELECT 'tariffs', COUNT(*) FROM tariffs
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'maintenance', COUNT(*) FROM maintenance
UNION ALL
SELECT 'feedback', COUNT(*) FROM feedback
UNION ALL
SELECT 'offers', COUNT(*) FROM offers
UNION ALL
SELECT 'customer_offers', COUNT(*) FROM customer_offers
UNION ALL
SELECT 'service_requests', COUNT(*) FROM service_requests
UNION ALL
SELECT 'notifications', COUNT(*) FROM notifications
UNION ALL
SELECT 'station_daily_usage', COUNT(*) FROM station_daily_usage
UNION ALL
SELECT 'vehicle_battery', COUNT(*) FROM vehicle_battery;

-- 2.update from payments
UPDATE payments
SET amount = 750.00
WHERE session_id = 5;

-- 3.update from station_daily_usage
UPDATE station_daily_usage
SET total_revenue = 750.00
WHERE station_id = 2
AND usage_date = '2026-10-03';

-- 4.join in customer_name,vehicle_model,charging_stations cs, charging point cp
SELECT
    c.customer_name,
    v.vehicle_model,
    cs.station_name,
    cp.charger_type,
    s.units_consumed,
    p.amount,
    p.payment_method,
    p.payment_status
FROM charging_sessions s
JOIN customers c
    ON s.customer_id = c.customer_id
JOIN vehicles v
    ON s.vehicle_id = v.vehicle_id
JOIN charging_stations cs
    ON s.station_id = cs.station_id
JOIN charging_points cp
    ON s.point_id = cp.point_id
JOIN payments p
    ON s.session_id = p.session_id;
 -- 5.sum of total revenue 
SELECT SUM(amount) AS total_revenue
FROM payments;

-- 6.count of payment
SELECT COUNT(*) AS total_payments
FROM payments;

-- 7. Average of payment
SELECT AVG(amount) AS average_payment
FROM payments;

-- 8. Max of payment
SELECT
    MAX(amount) AS highest_payment From payments;
    
    -- 9. Min of payments
SELECT
    MIN(amount) AS lowest_payment
FROM payments;
-- 10.Revenue group by of payment_method
SELECT
    payment_method,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method;

-- 11.payment group by of payment_method
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;

-- 12.group by of payment_method
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;

-- 13.total_payment in group by of payment_method & having in count
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method
HAVING COUNT(*) > 1;

-- 14.paymentof having count(*)>2
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method
HAVING COUNT(*) > 2;

-- 15.payment of group by & having 
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
WHERE payment_method = 'UPI'
GROUP BY payment_method
HAVING COUNT(*) > 2;


-- 16. where in avg of payment
SELECT *
FROM payments
WHERE amount > (
    SELECT AVG(amount)
    FROM payments
);

-- 17.avg of payments
SELECT AVG(amount) AS average_payment
FROM payments;

-- 18. highest_payment from payment
SELECT MAX(amount) AS highest_payment
FROM payments;

-- 19.lowest-payment from payment
SELECT MIN(amount) AS lowest_payment
FROM payments;

-- 20. order by Asc
SELECT *
FROM payments
ORDER BY amount ASC;

-- 21.order by desc
SELECT *
FROM payments
ORDER BY amount DESC;

-- 21.distinct of payment
SELECT DISTINCT payment_method
FROM payments;

-- 22. where from UPI
SELECT *
FROM payments
WHERE payment_method = 'UPI';

-- 23.Delete from payment_id=1
DELETE FROM payments
WHERE payment_id = 1;

-- 24.Drop payment
DROP TABLE payments;

USE ev_charging_system;
-- 25. show table 
SHOW TABLES;

-- 26. Desc of charging_session
DESC charging_sessions;

-- 27.desc of booking
DESC bookings;

-- 28.select from charging_session
SELECT * FROM charging_sessions;

SELECT * FROM payments;

-- 29.sum of revenue
SELECT SUM(amount) AS total_revenue
FROM payments;

-- 30.sum of revenue & group by payment_method
SELECT
    payment_method,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method;

-- 31.group by payment_method & order by revenue 
SELECT
    payment_method,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method
ORDER BY total_revenue DESC
LIMIT 1;

-- 32.payment limit 1
SELECT *
FROM payments
LIMIT 1;

-- 33. count of payment
SELECT COUNT(*) AS total_payments
FROM payments;

-- 34.count of payment & group by payment_method
SELECT
    payment_method,
    COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;

-- 35.count of sessions from charging_session
SELECT COUNT(*) AS total_sessions
FROM charging_sessions;

-- 36.desc of charging_session
DESC charging_sessions;

-- 37.select of charging_session
SELECT *
FROM charging_sessions;

-- 38.count of session group by session_station
SELECT
    session_status,
    COUNT(*) AS total_sessions
FROM charging_sessions
GROUP BY session_status;

-- 39.sum of units in charging_session
SELECT
    SUM(units_consumed) AS total_units
FROM charging_sessions;

-- 40.Avg of units in charging_session
SELECT
    AVG(units_consumed) AS average_units
FROM charging_sessions;

-- 41. max of charging_session
SELECT
    MAX(units_consumed) AS highest_units
FROM charging_sessions;

-- 42.sum of units & group by ststion_id
SELECT
    station_id,
    SUM(units_consumed) AS total_units
FROM charging_sessions
GROUP BY station_id;

-- 43.sum of amount join in session_id & group by session id & order by total_revenue in desc
SELECT
    cs.station_id,
    SUM(p.amount) AS total_revenue
FROM charging_sessions cs
JOIN payments p
    ON cs.session_id = p.session_id
GROUP BY cs.station_id
ORDER BY total_revenue DESC;

-- 44.sum of revenue sub query of station_revenue
SELECT
    station_id,
    SUM(amount) AS total_revenue
FROM payments p
JOIN charging_sessions cs
    ON p.session_id = cs.session_id
GROUP BY station_id
HAVING SUM(amount) > (
    SELECT AVG(station_revenue)
    FROM (
        SELECT SUM(amount) AS station_revenue
        FROM payments p
        JOIN charging_sessions cs
            ON p.session_id = cs.session_id
        GROUP BY station_id
    ) AS revenue_data
);
-- 45.view as station_revenue
CREATE VIEW station_revenue_view AS
SELECT
    cs.station_id,
    SUM(p.amount) AS total_revenue
FROM charging_sessions cs
JOIN payments p
    ON cs.session_id = p.session_id
GROUP BY cs.station_id;

-- 46.select revenue_view
SELECT *
FROM station_revenue_view;

-- 47.order by total_revenue desc
SELECT *
FROM station_revenue_view
ORDER BY total_revenue DESC;


DROP VIEW station_revenue_view;

-- 48. producer in revenue
DELIMITER //

CREATE PROCEDURE GetTotalRevenue()
BEGIN
    SELECT SUM(amount) AS total_revenue
    FROM payments;
END //

DELIMITER ;

-- 49. call get revinue
CALL GetTotalRevenue();

DROP PROCEDURE GetTotalRevenue;

CREATE PROCEDURE GetTotalRevenue()
BEGIN
    SELECT SUM(amount) AS total_revenue
    FROM payments
END //

DELIMITER ;

-- 50. producedure status in ev charging system
SHOW PROCEDURE STATUS
WHERE Db = 'ev_charging_system';

CALL GetTotalRevenue();

-- 51. procedure revenue join cs.session_id=p.session_id & group by cs.ststio_id
DELIMITER //

CREATE PROCEDURE GetStationRevenue(IN p_station_id INT)
BEGIN
    SELECT
        cs.station_id,
        SUM(p.amount) AS total_revenue
    FROM charging_sessions cs
    JOIN payments p
        ON cs.session_id = p.session_id
    WHERE cs.station_id = p_station_id
    GROUP BY cs.station_id;
END //

DELIMITER ;

CALL GetStationRevenue(1);

CALL GetStationRevenue(2);

DELIMITER //

CREATE TRIGGER after_session_insert
AFTER INSERT ON charging_sessions
FOR EACH ROW
BEGIN
    INSERT INTO session_log (session_id, message)
    VALUES (NEW.session_id, 'New charging session created');
END //

DELIMITER ;

 SELECT * FROM session_log;

-- 53. count of session & sum of units & join of customer_id & group by of customer_id, customer_name & order of unit desc 
 SELECT
    c.customer_id,
    c.customer_name,
    COUNT(cs.session_id) AS total_sessions,
    SUM(cs.units_consumed) AS total_units
FROM customers c
JOIN charging_sessions cs
    ON c.customer_id = cs.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_units DESC;

-- 54. count of payments & sum of amount & group by of payment method
SELECT
    payment_method,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_method;

-- 55. group by of station_id & order by of units in desc
SELECT
    cs.station_id,
    COUNT(cs.session_id) AS total_sessions,
    SUM(cs.units_consumed) AS total_units
FROM charging_sessions cs
GROUP BY cs.station_id
ORDER BY total_units DESC;

-- 56. join in session_id & group by year & month (start_datetime) & order by revenue_year and revenue_month
SELECT
    YEAR(cs.start_datetime) AS revenue_year,
    MONTH(cs.start_datetime) AS revenue_month,
    SUM(p.amount) AS total_revenue
FROM charging_sessions cs
JOIN payments p
    ON cs.session_id = p.session_id
WHERE p.payment_status = 'Completed'
GROUP BY
    YEAR(cs.start_datetime),
    MONTH(cs.start_datetime)
ORDER BY
    revenue_year,
    revenue_month;
    
    -- 57. join in customer_id & left join session_id & group by customer_id & customer_name & order by total_payment desc
    SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT cs.session_id) AS total_sessions,
    SUM(cs.units_consumed) AS total_units,
    SUM(p.amount) AS total_payment
FROM customers c
JOIN charging_sessions cs
    ON c.customer_id = cs.customer_id
LEFT JOIN payments p
    ON cs.session_id = p.session_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_payment DESC;

-- 58. left join in session_id where customer_id=1
SELECT
    cs.session_id,
    cs.customer_id,
    cs.units_consumed,
    p.amount,
    p.payment_status
FROM charging_sessions cs
LEFT JOIN payments p
    ON cs.session_id = p.session_id
WHERE cs.customer_id = 1;

-- 59. sum of units & where payment_status  
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM vehicles) AS total_vehicles,
    (SELECT COUNT(*) FROM charging_stations) AS total_stations,
    (SELECT COUNT(*) FROM charging_sessions) AS total_sessions,
    (SELECT SUM(units_consumed)
     FROM charging_sessions) AS total_units,
    (SELECT SUM(amount)
     FROM payments
     WHERE payment_status = 'Completed') AS total_revenue;
     

START TRANSACTION;


SELECT * FROM transaction_test;

ROLLBACK;

SELECT * FROM transaction_test;