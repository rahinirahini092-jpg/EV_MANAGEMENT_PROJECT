CREATE DATABASE ev_charging_system;

USE ev_charging_system;

USE ev_charging_system;

-- 1. Customers
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);

-- 2. Locations
CREATE TABLE locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    address VARCHAR(200)
);

-- 3. Charger Types
CREATE TABLE charger_types (
    charger_type_id INT PRIMARY KEY AUTO_INCREMENT,
    charger_type_name VARCHAR(50),
    maximum_power_kw DECIMAL(10,2),
    charging_standard VARCHAR(50)
);

-- 4. Charging Stations
CREATE TABLE charging_stations (
    station_id INT PRIMARY KEY AUTO_INCREMENT,
    location_id INT,
    station_name VARCHAR(100),
    total_points INT,
    station_status VARCHAR(30),
    FOREIGN KEY (location_id)
        REFERENCES locations(location_id)
);

-- 5. Vehicles
CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    vehicle_number VARCHAR(20) UNIQUE,
    vehicle_model VARCHAR(100),
    battery_capacity DECIMAL(10,2),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 6. Charging Points
CREATE TABLE charging_points (
    point_id INT PRIMARY KEY AUTO_INCREMENT,
    station_id INT,
    point_number VARCHAR(20),
    charger_type VARCHAR(50),
    power_kw DECIMAL(10,2),
    point_status VARCHAR(30),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id),
    UNIQUE (station_id, point_number)
);

-- 7. Bookings
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    station_id INT NOT NULL,
    point_id INT,
    booking_date DATE,
    start_time TIME,
    end_time TIME,
    booking_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id),
    FOREIGN KEY (point_id)
        REFERENCES charging_points(point_id)
);

-- 8. Charging Sessions
CREATE TABLE charging_sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    station_id INT NOT NULL,
    point_id INT NOT NULL,
    start_datetime DATETIME,
    end_datetime DATETIME,
    units_consumed DECIMAL(10,2),
    session_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id),
    FOREIGN KEY (point_id)
        REFERENCES charging_points(point_id)
);

-- 9. Tariffs
CREATE TABLE tariffs (
    tariff_id INT PRIMARY KEY AUTO_INCREMENT,
    charger_type_id INT NOT NULL,
    price_per_kwh DECIMAL(10,2),
    effective_from DATE,
    effective_to DATE,
    FOREIGN KEY (charger_type_id)
        REFERENCES charger_types(charger_type_id)
);

-- 10. Payments
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    customer_id INT NOT NULL,
    amount DECIMAL(10,2),
    payment_date DATETIME,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (session_id)
        REFERENCES charging_sessions(session_id),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 11. Employees
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    job_role VARCHAR(50),
    station_id INT,
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id)
);

-- 12. Maintenance
CREATE TABLE maintenance (
    maintenance_id INT PRIMARY KEY AUTO_INCREMENT,
    point_id INT NOT NULL,
    employee_id INT,
    maintenance_date DATE,
    issue_description VARCHAR(255),
    maintenance_status VARCHAR(30),
    cost DECIMAL(10,2),
    FOREIGN KEY (point_id)
        REFERENCES charging_points(point_id),
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

-- 13. Feedback
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    station_id INT NOT NULL,
    rating INT,
    comments VARCHAR(500),
    feedback_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id)
);

-- 14. Offers
CREATE TABLE offers (
    offer_id INT PRIMARY KEY AUTO_INCREMENT,
    offer_name VARCHAR(100),
    discount_percentage DECIMAL(5,2),
    start_date DATE,
    end_date DATE,
    offer_status VARCHAR(30)
);

-- 15. Customer Offers
CREATE TABLE customer_offers (
    customer_offer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    offer_id INT NOT NULL,
    assigned_date DATE,
    used_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (offer_id)
        REFERENCES offers(offer_id)
);

-- 16. Service Requests
CREATE TABLE service_requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    station_id INT NOT NULL,
    request_type VARCHAR(100),
    request_description VARCHAR(500),
    request_date DATE,
    request_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id)
);

-- 17. Notifications
CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    notification_type VARCHAR(50),
    message VARCHAR(500),
    notification_date DATETIME,
    read_status VARCHAR(20),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 18. Station Daily Usage
CREATE TABLE station_daily_usage (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    station_id INT NOT NULL,
    usage_date DATE,
    total_sessions INT,
    total_units_consumed DECIMAL(12,2),
    total_revenue DECIMAL(12,2),
    FOREIGN KEY (station_id)
        REFERENCES charging_stations(station_id)
);

-- 19. Vehicle Battery
CREATE TABLE vehicle_battery (
    battery_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT NOT NULL,
    battery_health_percentage DECIMAL(5,2),
    current_charge_percentage DECIMAL(5,2),
    last_checked_date DATE,
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (session_id)
    REFERENCES charging_sessions(session_id)
);

CREATE TABLE session_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT,
    message VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

 CREATE TABLE transaction_test (
    id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);