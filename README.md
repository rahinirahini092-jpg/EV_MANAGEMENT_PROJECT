# EV Charging Management System (SQL Project)

## Project Overview

The **EV Charging Management System** is a MySQL database project designed to manage electric vehicle (EV) charging operations. It stores information about customers, vehicles, charging locations, stations, charging points, bookings, charging sessions, tariffs, payments, maintenance, and other related activities.

This project focuses on SQL database design, table relationships, data insertion, data retrieval, and database programming.

## Technologies Used

- MySQL
- SQL
- MySQL Workbench (for running and managing SQL scripts)

## Project Files

| File | Description |
|---|---|
| `EV MANAGEMENT 2 Tables.sql` | Creates the database and tables, including primary-key and foreign-key relationships. |
| `EV MANAGEMENT 2 Values.sql` | Inserts sample records into the project tables. |
| `EV MANAGEMENT 2 Quaries.sql` | Contains SQL queries for retrieving, updating, aggregating, and analysing project data. |

## Database Name

```sql
ev_charging_system
```

## Main Database Tables

The schema script defines the following tables:

1. `customers` – Stores customer details such as name, phone number, email, and city.
2. `locations` – Stores charging location names, cities, states, and addresses.
3. `charger_types` – Stores charger types, maximum power, and charging standards.
4. `charging_stations` – Stores charging station details and their locations.
5. `vehicles` – Stores customer vehicle details and battery capacity.
6. `charging_points` – Stores individual charging points, charger type, power, and availability status.
7. `bookings` – Stores customer charging-point booking details.
8. `charging_sessions` – Stores charging session dates, times, units consumed, and status.
9. `tariffs` – Stores charger-type pricing and effective dates.
10. `payments` – Stores session payment amounts, dates, methods, and statuses.
11. `employees` – Stores employee details and assigned stations.
12. `maintenance` – Stores charging-point maintenance records, issues, status, and cost.
13. `feedback` – Stores customer ratings and comments about stations.
14. `offers` – Stores discount offers and their validity.
15. `customer_offers` – Tracks offers assigned to customers and whether they were used.
16. `service_requests` – Stores customer service requests and their status.
17. `notifications` – Stores customer notifications and read status.
18. `station_daily_usage` – Stores daily station session counts, units consumed, and revenue.
19. `vehicle_battery` – Stores vehicle battery health and current charge percentages.
20. `session_log` – Stores messages generated for charging-session events.
21. `transaction_test` – A small table included for transaction testing.

> Note: The schema script contains a second `CREATE TABLE payments` statement. Since `payments` is already created earlier, run only the intended definition once. The sample-data script also contains a second set of payment inserts; check which payment structure and records you intend to use before running both sets.

## SQL Concepts Demonstrated

The query script demonstrates:

- `CREATE DATABASE`, `USE`, `CREATE TABLE`, `SHOW TABLES`, and `DESC`
- `INSERT`, `SELECT`, `UPDATE`, and `DELETE`
- Primary keys and foreign keys
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions: `SUM()`, `COUNT()`, `AVG()`, `MAX()`, and `MIN()`
- `GROUP BY` and `HAVING`
- `WHERE`, `DISTINCT`, `ORDER BY`, and `LIMIT`
- Subqueries
- Views (`CREATE VIEW`)
- Stored procedures (`CREATE PROCEDURE` and `CALL`)
- Triggers (`CREATE TRIGGER`)
- Transactions (`START TRANSACTION`, `ROLLBACK`)

## How to Run the Project

1. Open MySQL Workbench and connect to your MySQL server.
2. Open `EV MANAGEMENT 2 Tables.sql`.
3. Run the database and table creation statements.
4. Review the duplicate `payments` table definition and keep only the intended definition.
5. Open `EV MANAGEMENT 2 Values.sql`.
6. Run the sample data insertion statements in the correct order so referenced parent records exist before child records.
7. Open `EV MANAGEMENT 2 Quaries.sql`.
8. Run the queries individually or in suitable sections.
9. Check the result grids to verify the returned data.

## Example Queries

### 1. Display all tables

```sql
USE ev_charging_system;
SHOW TABLES;
```

### 2. Calculate total payment amount

```sql
SELECT SUM(amount) AS total_revenue
FROM payments;
```

### 3. Count charging sessions

```sql
SELECT COUNT(*) AS total_sessions
FROM charging_sessions;
```

### 4. Find revenue by payment method

```sql
SELECT
    payment_method,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method;
```

### 5. View customer, vehicle, station, session, and payment details

```sql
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
```

## Project Learning Outcomes

Through this project, I practised:

- Designing a relational database for an EV charging use case.
- Creating tables and defining primary-key and foreign-key relationships.
- Inserting and managing sample records.
- Writing joins and aggregate queries.
- Analysing charging sessions, units consumed, and payment amounts.
- Creating and using views, stored procedures, and triggers.
- Practising transaction commands.

## Important Notes

- Run the table-creation script before inserting sample data.
- Insert parent-table records before dependent child-table records to satisfy foreign-key constraints.
- The query script includes `DELETE FROM payments` and `DROP TABLE payments`. These are destructive commands. Do not run them unless you intentionally want to delete the specified record or remove the table.
- The query script also drops `station_revenue_view` and `GetTotalRevenue` at certain points. Run those statements only when you intend to remove those database objects.
- The payment table is defined twice in the supplied schema file, and the payment data is inserted twice in the supplied values file. Review these sections before running the complete scripts from top to bottom.

---

**Project:** EV Charging Management System  
**Database:** MySQL  
**Project Type:** SQL Database Management Project
