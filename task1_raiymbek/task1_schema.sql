CREATE TABLE IF NOT EXISTS stations (
    station_id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL CHECK (capacity >= 0),
    opened_date DATE NOT NULL 
        CHECK (opened_date >= '2026-01-01'),
    active BOOLEAN DEFAULT true
);

CREATE TABLE IF NOT EXISTS bikes (
    bike_id SERIAL PRIMARY KEY,
    station_id INT REFERENCES stations(station_id),
    model VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'available',
    purchase_date DATE NOT NULL CHECK (purchase_date >= '2026-01-01'),
    maintenance_cost NUMERIC(10,2) DEFAULT 0 CHECK (maintenance_cost >= 0)
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_joined DATE NOT NULL CHECK (date_joined >= '2026-01-01'),
    wallet_balance NUMERIC(10,2) DEFAULT 0 CHECK (wallet_balance >= 0),
    active BOOLEAN DEFAULT true
);


CREATE TABLE IF NOT EXISTS rentals (
    rental_id SERIAL PRIMARY KEY,
    bike_id INT NOT NULL REFERENCES bikes(bike_id),
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    start_date DATE NOT NULL CHECK (start_date >= '2026-01-01'),
    end_date DATE,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    UNIQUE(bike_id, start_date)  
);


INSERT INTO stations (code, name, capacity, opened_date) VALUES
('ST01', 'Central Park Station', 25, '2026-02-10'),
('ST02', 'Riverside Station', 15, '2026-03-01'),
('ST03', 'Old Town Station', 30, '2026-01-15');

INSERT INTO bikes (station_id, model, status, purchase_date, maintenance_cost) VALUES
(1, 'EcoRide 3000', 'available', '2026-03-01', 0),
(1, 'UrbanX Pro', 'maintenance', '2026-02-20', 12.50),
(2, 'Speedster Lite', 'available', '2026-04-10', 0);

INSERT INTO customers (full_name, email, date_joined, wallet_balance) VALUES
('Alice Johnson', 'alice@gmail.com', '2026-02-01', 50),
('Mark Lee', 'mark.lee@mail.com', '2026-03-05', 10),
('Sofia Patel', 'sofia_patel@mail.com', '2026-01-20', 100);

INSERT INTO rentals (bike_id, customer_id, start_date, end_date, price) VALUES
(1, 1, '2026-04-01', '2026-04-02', 12),
(3, 2, '2026-05-10', NULL, 5),
(2, 3, '2026-06-03', NULL, 8);
