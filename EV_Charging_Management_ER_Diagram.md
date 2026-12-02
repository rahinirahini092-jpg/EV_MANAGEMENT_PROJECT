# EV Charging Management System – ER Diagram

The following Mermaid ER diagram is based on the supplied SQL schema.

```mermaid
erDiagram
    CUSTOMERS ||--o{ VEHICLES : owns
    CUSTOMERS ||--o{ BOOKINGS : makes
    CUSTOMERS ||--o{ CHARGING_SESSIONS : uses
    CUSTOMERS ||--o{ PAYMENTS : makes
    CUSTOMERS ||--o{ FEEDBACK : gives
    CUSTOMERS ||--o{ CUSTOMER_OFFERS : receives
    CUSTOMERS ||--o{ SERVICE_REQUESTS : raises
    CUSTOMERS ||--o{ NOTIFICATIONS : receives
    LOCATIONS ||--o{ CHARGING_STATIONS : contains
    CHARGING_STATIONS ||--o{ CHARGING_POINTS : has
    CHARGING_STATIONS ||--o{ BOOKINGS : receives
    CHARGING_STATIONS ||--o{ CHARGING_SESSIONS : hosts
    CHARGING_STATIONS ||--o{ EMPLOYEES : assigns
    CHARGING_STATIONS ||--o{ FEEDBACK : receives
    CHARGING_STATIONS ||--o{ SERVICE_REQUESTS : handles
    CHARGING_STATIONS ||--o{ STATION_DAILY_USAGE : records
    VEHICLES ||--o{ BOOKINGS : booked_for
    VEHICLES ||--o{ CHARGING_SESSIONS : charged_in
    VEHICLES ||--o{ VEHICLE_BATTERY : has
    CHARGING_POINTS ||--o{ BOOKINGS : selected_for
    CHARGING_POINTS ||--o{ CHARGING_SESSIONS : used_in
    CHARGING_POINTS ||--o{ MAINTENANCE : needs
    CHARGER_TYPES ||--o{ TARIFFS : has
    CHARGING_SESSIONS ||--o{ PAYMENTS : generates
    EMPLOYEES ||--o{ MAINTENANCE : performs
    OFFERS ||--o{ CUSTOMER_OFFERS : assigned_as

    CUSTOMERS {
        INT customer_id PK
        VARCHAR customer_name
        VARCHAR phone
        VARCHAR email
        VARCHAR city
    }
    LOCATIONS {
        INT location_id PK
        VARCHAR location_name
        VARCHAR city
        VARCHAR state
        VARCHAR address
    }
    CHARGER_TYPES {
        INT charger_type_id PK
        VARCHAR charger_type_name
        DECIMAL maximum_power_kw
        VARCHAR charging_standard
    }
    CHARGING_STATIONS {
        INT station_id PK
        INT location_id FK
        VARCHAR station_name
        INT total_points
        VARCHAR station_status
    }
    VEHICLES {
        INT vehicle_id PK
        INT customer_id FK
        VARCHAR vehicle_number
        VARCHAR vehicle_model
        DECIMAL battery_capacity
    }
    CHARGING_POINTS {
        INT point_id PK
        INT station_id FK
        INT point_number
        VARCHAR charger_type
        DECIMAL power_kw
        VARCHAR point_status
    }
    BOOKINGS {
        INT booking_id PK
        INT customer_id FK
        INT vehicle_id FK
        INT station_id FK
        INT point_id FK
        DATE booking_date
        VARCHAR booking_status
    }
    CHARGING_SESSIONS {
        INT session_id PK
        INT customer_id FK
        INT vehicle_id FK
        INT station_id FK
        INT point_id FK
        DECIMAL units_consumed
        VARCHAR session_status
    }
    TARIFFS {
        INT tariff_id PK
        INT charger_type_id FK
        DECIMAL price_per_kwh
    }
    PAYMENTS {
        INT payment_id PK
        INT session_id FK
        INT customer_id FK
        DECIMAL amount
        VARCHAR payment_method
        VARCHAR payment_status
    }
    EMPLOYEES {
        INT employee_id PK
        INT station_id FK
        VARCHAR employee_name
        VARCHAR job_role
    }
    MAINTENANCE {
        INT maintenance_id PK
        INT point_id FK
        INT employee_id FK
        DATE maintenance_date
        DECIMAL cost
    }
    FEEDBACK {
        INT feedback_id PK
        INT customer_id FK
        INT station_id FK
        INT rating
    }
    OFFERS {
        INT offer_id PK
        VARCHAR offer_name
        DECIMAL discount_percentage
    }
    CUSTOMER_OFFERS {
        INT customer_offer_id PK
        INT customer_id FK
        INT offer_id FK
        VARCHAR used_status
    }
    SERVICE_REQUESTS {
        INT request_id PK
        INT customer_id FK
        INT station_id FK
        VARCHAR request_type
        VARCHAR request_status
    }
    NOTIFICATIONS {
        INT notification_id PK
        INT customer_id FK
        VARCHAR notification_type
        VARCHAR read_status
    }
    STATION_DAILY_USAGE {
        INT usage_id PK
        INT station_id FK
        DATE usage_date
        DECIMAL total_revenue
    }
    VEHICLE_BATTERY {
        INT battery_id PK
        INT vehicle_id FK
        DECIMAL battery_health_percentage
        DECIMAL current_charge_percentage
    }
    SESSION_LOG {
        INT log_id PK
        INT session_id
        VARCHAR message
    }
    TRANSACTION_TEST {
        INT id PK
        VARCHAR customer_name
    }
```

## Relationship and schema notes

- `||--o{` means one parent record can be related to zero or many child records.
- `SESSION_LOG.session_id` is not declared as a foreign key in the supplied SQL, so no enforced relationship is drawn to `CHARGING_SESSIONS`.
- `TRANSACTION_TEST` is a standalone test table in the supplied schema.
- `CHARGING_POINTS.charger_type` is a text column, not a foreign key to `CHARGER_TYPES`; therefore that relationship is not drawn.
- The supplied schema contains two `CREATE TABLE payments` statements. This diagram shows the first definition, which includes both `session_id` and `customer_id`. Resolve the duplicate definition before running the schema as one script.
