-- Fleet Analytics: criação das tabelas

CREATE TABLE vehicles (
    vehicle_id   SERIAL PRIMARY KEY,
    plate        VARCHAR(8)  NOT NULL UNIQUE,
    brand        VARCHAR(50) NOT NULL,
    model        VARCHAR(50) NOT NULL,
    year         INTEGER     NOT NULL,
    vehicle_type VARCHAR(30) NOT NULL
);

CREATE TABLE trips (
    trip_id     SERIAL PRIMARY KEY,
    vehicle_id  INTEGER       NOT NULL,
    trip_date   DATE          NOT NULL,
    start_km    NUMERIC(10,1) NOT NULL,
    end_km      NUMERIC(10,1) NOT NULL,
    fuel_liters NUMERIC(6,2)  NOT NULL CHECK (fuel_liters > 0),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles (vehicle_id),
    CHECK (end_km > start_km)
);

CREATE TABLE maintenance (
    maintenance_id   SERIAL PRIMARY KEY,
    vehicle_id       INTEGER       NOT NULL,
    maintenance_date DATE          NOT NULL,
    maintenance_type VARCHAR(50)   NOT NULL,
    maintenance_cost NUMERIC(10,2) NOT NULL CHECK (maintenance_cost >= 0),
    description      TEXT,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles (vehicle_id)
);