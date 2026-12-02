INSERT INTO customers
(customer_name, phone, email, city)
VALUES
('Arun Kumar','6380298917','arun@gmail.com','Chennai'),
('Priya Devi','9488160613','priya@gmail.com','Madurai'),
('Karthik Raj','9076098732','karthik@gmail.com','Coimbatore'),
('Divya Sri','9876543213','divya@gmail.com','Trichy'),
('Rahul Kumar','9634792014','rahul@gmail.com','Salem'),
('Meena Devi','9735048185','meena@gmail.com','Chennai'),
('Suresh Babu','9068391583','suresh@gmail.com','Erode'),
('Anitha Raj','9739520159','anitha@gmail.com','Tirunelveli'),
('Vijay Kumar','9764329077','vijay@gmail.com','Chennai'),
('Sneha Priya','9863910635','sneha@gmail.com','Madurai');

INSERT INTO locations
(location_name, city, state, address)
VALUES
('Anna Nagar Charging Hub','Chennai','Tamil Nadu','Anna Nagar'),
('OMR EV Hub','Chennai','Tamil Nadu','Old Mahabalipuram Road'),
('Madurai Central EV Hub','Madurai','Tamil Nadu','KK Nagar'),
('Coimbatore EV Hub','Coimbatore','Tamil Nadu','Gandhipuram'),
('Trichy EV Hub','Trichy','Tamil Nadu','Thillai Nagar');

INSERT INTO charger_types
(charger_type_name, maximum_power_kw, charging_standard)
VALUES
('AC Slow',7.20,'Type 2'),
('AC Fast',22.00,'Type 2'),
('DC Fast',60.00,'CCS2'),
('DC Ultra Fast',120.00,'CCS2'),
('DC Fast',50.00,'CHAdeMO');

INSERT INTO charging_stations
(location_id, station_name, total_points, station_status)
VALUES
(1,'Anna Nagar EV Station',4,'Active'),
(2,'OMR Fast Charge Hub',6,'Active'),
(3,'Madurai Central EV Station',4,'Active'),
(4,'Coimbatore Green Charge',5,'Active'),
(5,'Trichy EV Station',3,'Maintenance');

INSERT INTO vehicles
(customer_id, vehicle_number, vehicle_model, battery_capacity)
VALUES
(1,'TN01AB1234','Tata Nexon EV',40.50),
(2,'TN58CD2345','MG ZS EV',50.30),
(3,'TN38EF3456','Hyundai Kona EV',39.20),
(4,'TN45GH4567','Tata Tiago EV',24.00),
(5,'TN30IJ5678','Mahindra XUV400',39.40),
(6,'TN01KL6789','Tata Punch EV',35.00),
(7,'TN33MN7890','BYD Atto 3',60.48),
(8,'TN72OP8901','Citroen eC3',29.20),
(9,'TN01QR9012','Tata Nexon EV',40.50),
(10,'TN58ST0123','MG Comet EV',17.30);

INSERT INTO charging_points
(station_id, point_number, charger_type, power_kw, point_status)
VALUES
(1,'P01','AC Slow',7.20,'Available'),
(1,'P02','AC Fast',22.00,'Available'),

(2,'P01','DC Fast',60.00,'Available'),
(2,'P02','DC Ultra Fast',120.00,'Busy'),

(3,'P01','AC Fast',22.00,'Available'),
(3,'P02','DC Fast',60.00,'Busy'),

(4,'P01','AC Fast',22.00,'Available'),
(4,'P02','DC Fast',60.00,'Available'),

(5,'P01','DC Ultra Fast',120.00,'Available'),
(5,'P02','AC Fast',22.00,'Available');

INSERT INTO employees
(employee_name, phone, email, job_role, station_id)
VALUES
('Ramesh Kumar','9000000001','ramesh@ev.com','Manager',1),
('Sathish Raj','9000000002','sathish@ev.com','Technician',1),
('Manoj Kumar','9000000003','manoj@ev.com','Manager',2),
('Lakshmi Devi','9000000004','lakshmi@ev.com','Technician',2),
('Gokul Raj','9000000005','gokul@ev.com','Manager',3),
('Priya Kumar','9000000006','priya@ev.com','Technician',3);

INSERT INTO bookings
(customer_id, vehicle_id, station_id, point_id,
 booking_date, start_time, end_time, booking_status)
VALUES
(1,1,1,1,'2026-10-01','09:00:00','10:00:00','Completed'),
(2,2,1,2,'2026-10-01','10:00:00','11:00:00','Completed'),
(3,3,2,3,'2026-10-02','11:00:00','12:00:00','Completed'),
(4,4,3,5,'2026-10-02','14:00:00','15:00:00','Confirmed'),
(5,5,2,4,'2026-10-03','16:00:00','17:00:00','Confirmed'),
(6,6,4,7,'2026-10-03','17:00:00','18:00:00','Cancelled');

INSERT INTO charging_sessions
(customer_id, vehicle_id, station_id, point_id,
 start_datetime, end_datetime, units_consumed, session_status)
VALUES
(1,1,1,1,'2026-10-01 09:05:00','2026-10-01 10:00:00',25.50,'Completed'),
(2,2,1,2,'2026-10-01 10:05:00','2026-10-01 11:00:00',35.20,'Completed'),
(3,3,2,3,'2026-10-02 11:05:00','2026-10-02 12:00:00',40.00,'Completed'),
(4,4,3,5,'2026-10-02 14:05:00','2026-10-02 15:00:00',18.50,'Completed'),
(5,5,2,4,'2026-10-03 16:05:00','2026-10-03 17:00:00',30.00,'Completed');

INSERT INTO tariffs
(charger_type_id, price_per_kwh, effective_from, effective_to)
VALUES
(1,8.00,'2026-01-01','2026-12-31'),
(2,12.00,'2026-01-01','2026-12-31'),
(3,18.00,'2026-01-01','2026-12-31'),
(4,25.00,'2026-01-01','2026-12-31'),
(5,16.00,'2026-01-01','2026-12-31');

INSERT INTO payments
(session_id, customer_id, amount, payment_date,
 payment_method, payment_status)
VALUES
(1,1,204.00,'2026-10-01 10:05:00','UPI','Paid'),
(2,2,422.40,'2026-10-01 11:05:00','Card','Paid'),
(3,3,720.00,'2026-10-02 12:05:00','UPI','Paid'),
(4,4,222.00,'2026-10-02 15:05:00','Cash','Paid'),
(5,5,540.00,'2026-10-03 17:05:00','UPI','Paid');

INSERT INTO maintenance
(point_id, employee_id, maintenance_date,
 issue_description, maintenance_status, cost)
VALUES
(3,2,'2026-09-25','Connector issue','Completed',2500.00),
(6,4,'2026-09-27','Power fluctuation','Completed',3500.00),
(10,6,'2026-09-29','Charging cable issue','Pending',1800.00);

INSERT INTO feedback
(customer_id, station_id, rating, comments, feedback_date)
VALUES
(1,1,5,'Excellent charging service','2026-10-01'),
(2,1,4,'Good service','2026-10-01'),
(3,2,5,'Very fast charging','2026-10-02'),
(4,3,4,'Good experience','2026-10-02'),
(5,2,3,'Waiting time was high','2026-10-03');

INSERT INTO offers
(offer_name, discount_percentage, start_date, end_date, offer_status)
VALUES
('New Customer Offer',10.00,'2026-01-01','2026-12-31','Active'),
('Weekend Offer',15.00,'2026-01-01','2026-12-31','Active'),
('Festival Offer',20.00,'2026-10-01','2026-11-30','Active');

INSERT INTO customer_offers
(customer_id, offer_id, assigned_date, used_status)
VALUES
(1,1,'2026-01-10','Used'),
(2,1,'2026-01-12','Used'),
(3,2,'2026-01-15','Not Used'),
(4,3,'2026-10-01','Not Used'),
(5,2,'2026-02-01','Used');

INSERT INTO service_requests
(customer_id, station_id, request_type,
 request_description, request_date, request_status)
VALUES
(1,1,'Charging Issue','Charging stopped suddenly','2026-10-01','Resolved'),
(2,1,'Payment Issue','Payment confirmation delayed','2026-10-01','Resolved'),
(3,2,'Charger Issue','Charging speed is low','2026-10-02','Pending'),
(4,3,'General','Station information required','2026-10-02','Resolved');

INSERT INTO notifications
(customer_id, notification_type, message,
 notification_date, read_status)
VALUES
(1,'Payment','Payment successful','2026-10-01 10:06:00','Read'),
(2,'Booking','Booking confirmed','2026-10-01 09:00:00','Read'),
(3,'Offer','New offer available','2026-10-02 08:00:00','Unread'),
(4,'Session','Charging session completed','2026-10-02 15:05:00','Read');

INSERT INTO station_daily_usage
(station_id, usage_date, total_sessions,
 total_units_consumed, total_revenue)
VALUES
(1,'2026-10-01',2,60.70,626.40),
(2,'2026-10-02',1,40.00,720.00),
(3,'2026-10-02',1,18.50,222.00),
(2,'2026-10-03',1,30.00,540.00);

INSERT INTO vehicle_battery
(vehicle_id, battery_health_percentage,
 current_charge_percentage, last_checked_date)
VALUES
(1,96.50,80.00,'2026-10-01'),
(2,94.20,75.00,'2026-10-01'),
(3,92.80,65.00,'2026-10-02'),
(4,97.00,90.00,'2026-10-02'),
(5,91.50,55.00,'2026-10-03'),
(6,95.00,70.00,'2026-10-03');

INSERT INTO payments
(session_id, amount, payment_method, payment_status)
VALUES
(1, 25.50, 'UPI', 'Completed'),
(2, 35.20, 'Card', 'Completed'),
(3, 40.00, 'UPI', 'Completed'),
(4, 18.50, 'Cash', 'Completed'),
(5, 30.00, 'UPI', 'Completed');

INSERT INTO charging_sessions
(customer_id, vehicle_id, station_id, point_id,
 start_datetime, end_datetime, units_consumed, session_status)
VALUES
(1, 1, 1, 1, NOW(), DATE_ADD(NOW(), INTERVAL 1 HOUR),
 20.50, 'Completed');
 
 INSERT INTO transaction_test
VALUES (1, 'Arun Kumar');