-- Fleet Analytics: carga de dados fictícios

-- Limpa as tabelas para permitir reexecutar o script
TRUNCATE TABLE trips, maintenance, vehicles RESTART IDENTITY;

-- 1) Veículos (12 registros, inseridos manualmente)
INSERT INTO vehicles (plate, brand, model, year, vehicle_type) VALUES
('FLT1A01', 'Fiat',          'Fiorino',  2021, 'Carro'),
('FLT1A02', 'Volkswagen',    'Saveiro',  2022, 'Carro'),
('FLT1A03', 'Chevrolet',     'Montana',  2023, 'Carro'),
('FLT1A04', 'Fiat',          'Strada',   2020, 'Carro'),
('FLT1A05', 'Renault',       'Master',   2019, 'Van'),
('FLT1A06', 'Mercedes-Benz', 'Sprinter', 2021, 'Van'),
('FLT1A07', 'Fiat',          'Ducato',   2022, 'Van'),
('FLT1A08', 'Peugeot',       'Boxer',    2018, 'Van'),
('FLT1A09', 'Mercedes-Benz', 'Accelo',   2020, 'Caminhão'),
('FLT1A10', 'Volkswagen',    'Delivery', 2021, 'Caminhão'),
('FLT1A11', 'Ford',          'Cargo',    2019, 'Caminhão'),
('FLT1A12', 'Iveco',         'Daily',    2022, 'Caminhão');

-- Fixa a semente do sorteio: os números aleatórios saem sempre iguais
SELECT setseed(0.42);

-- 2) Viagens (40 por veículo = 480 registros, geradas automaticamente)
INSERT INTO trips (vehicle_id, trip_date, start_km, end_km, fuel_liters)
SELECT
    vehicle_id,
    trip_date,
    start_km,
    start_km + distance_km,
    ROUND((distance_km / km_per_liter)::numeric, 2)
FROM (
    SELECT
        v.vehicle_id,
        DATE '2026-01-01' + (random() * 364)::int AS trip_date,
        ROUND((10000 + random() * 80000)::numeric, 1) AS start_km,
        ROUND((20 + random() * 380)::numeric, 1) AS distance_km,
        (CASE v.vehicle_type
            WHEN 'Carro'    THEN 12
            WHEN 'Van'      THEN 9
            WHEN 'Caminhão' THEN 4.5
         END) * (0.85 + random() * 0.3) AS km_per_liter
    FROM vehicles v
    CROSS JOIN generate_series(1, 40)
) AS base;

-- 3) Manutenções (4 por veículo = 48 registros, geradas automaticamente)
INSERT INTO maintenance (vehicle_id, maintenance_date, maintenance_type, maintenance_cost, description)
SELECT
    v.vehicle_id,
    DATE '2026-01-01' + (random() * 364)::int,
    (ARRAY['Troca de óleo', 'Troca de pneus', 'Revisão geral', 'Freios', 'Suspensão'])[1 + floor(random() * 5)::int],
    ROUND((150 + random() * 2850)::numeric, 2),
    'Registro de manutenção fictício'
FROM vehicles v
CROSS JOIN generate_series(1, 4);