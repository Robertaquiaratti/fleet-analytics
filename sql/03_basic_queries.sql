-- Fleet Analytics: consultas básicas

-- 1) Todos os veículos da frota
SELECT *
FROM vehicles;

-- 2) Vans cadastradas, em ordem de placa
SELECT plate, brand, model
FROM vehicles
WHERE vehicle_type = 'Van'
ORDER BY plate;

-- 3) As 10 viagens mais longas (acima de 300 km)
SELECT trip_id, vehicle_id, trip_date, end_km - start_km AS distance_km
FROM trips
WHERE end_km - start_km > 300
ORDER BY distance_km DESC
LIMIT 10;

-- 4) Manutenções caras (acima de R$ 2.000), da mais cara para a mais barata
SELECT maintenance_id, vehicle_id, maintenance_type, maintenance_cost
FROM maintenance
WHERE maintenance_cost > 2000
ORDER BY maintenance_cost DESC;


-- 5) Uso de cada veículo: quantidade de viagens e km total
SELECT
    vehicle_id,
    COUNT(*) AS total_trips,
    ROUND(SUM(end_km - start_km), 1) AS total_km
FROM trips
GROUP BY vehicle_id
ORDER BY total_km DESC;

-- 6) Custo de manutenção por veículo
SELECT
    vehicle_id,
    COUNT(*) AS total_maintenances,
    SUM(maintenance_cost) AS total_cost,
    ROUND(AVG(maintenance_cost), 2) AS avg_cost
FROM maintenance
GROUP BY vehicle_id
ORDER BY total_cost DESC;

-- 7) Veículos com custo total de manutenção acima de R$ 7.000
SELECT
    vehicle_id,
    SUM(maintenance_cost) AS total_cost
FROM maintenance
GROUP BY vehicle_id
HAVING SUM(maintenance_cost) > 7000
ORDER BY total_cost DESC;