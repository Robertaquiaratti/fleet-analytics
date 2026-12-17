-- Fleet Analytics: consultas com JOIN

-- 1) Viagens com os dados do veículo (20 primeiras por data)
SELECT
    v.plate,
    v.brand,
    v.model,
    t.trip_date,
    t.end_km - t.start_km AS distance_km
FROM trips t
INNER JOIN vehicles v ON v.vehicle_id = t.vehicle_id
ORDER BY t.trip_date
LIMIT 20;

-- 2) Uso de cada veículo (a consulta 5 anterior, agora com nomes)
SELECT
    v.plate,
    v.brand,
    v.model,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.end_km - t.start_km), 1) AS total_km
FROM vehicles v
INNER JOIN trips t ON t.vehicle_id = v.vehicle_id
GROUP BY v.plate, v.brand, v.model
ORDER BY total_km DESC;

-- 3) Custo de manutenção de cada veículo (a consulta 6 anterior, agora com nomes)
SELECT
    v.plate,
    v.brand,
    v.model,
    COUNT(*) AS total_maintenances,
    SUM(m.maintenance_cost) AS total_cost
FROM vehicles v
INNER JOIN maintenance m ON m.vehicle_id = v.vehicle_id
GROUP BY v.plate, v.brand, v.model
ORDER BY total_cost DESC;