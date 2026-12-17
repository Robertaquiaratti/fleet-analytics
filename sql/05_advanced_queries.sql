-- Fleet Analytics: consultas avançadas

-- 1) CTE: custo de manutenção por km rodado
WITH km_by_vehicle AS (
    SELECT vehicle_id, SUM(end_km - start_km) AS total_km
    FROM trips
    GROUP BY vehicle_id
),
cost_by_vehicle AS (
    SELECT vehicle_id, SUM(maintenance_cost) AS total_cost
    FROM maintenance
    GROUP BY vehicle_id
)
SELECT
    v.plate,
    v.brand,
    v.model,
    k.total_km,
    c.total_cost,
    ROUND(c.total_cost / k.total_km, 4) AS cost_per_km
FROM vehicles v
INNER JOIN km_by_vehicle k   ON k.vehicle_id = v.vehicle_id
INNER JOIN cost_by_vehicle c ON c.vehicle_id = v.vehicle_id
ORDER BY cost_per_km DESC;

-- 2) CASE WHEN + window function: consumo (km/L) comparado à média do tipo de veículo
WITH fuel_efficiency AS (
    SELECT
        v.plate,
        v.model,
        v.vehicle_type,
        ROUND(SUM(t.end_km - t.start_km) / SUM(t.fuel_liters), 2) AS km_per_liter
    FROM vehicles v
    INNER JOIN trips t ON t.vehicle_id = v.vehicle_id
    GROUP BY v.plate, v.model, v.vehicle_type
)
SELECT
    plate,
    model,
    vehicle_type,
    km_per_liter,
    ROUND(AVG(km_per_liter) OVER (PARTITION BY vehicle_type), 2) AS type_avg,
    CASE
        WHEN km_per_liter < AVG(km_per_liter) OVER (PARTITION BY vehicle_type)
            THEN 'Abaixo da média'
        ELSE 'Na média ou acima'
    END AS performance
FROM fuel_efficiency
ORDER BY vehicle_type, km_per_liter;

-- 3) Subquery: viagens mais longas que a média de todas as viagens
SELECT trip_id, vehicle_id, end_km - start_km AS distance_km
FROM trips
WHERE end_km - start_km > (SELECT AVG(end_km - start_km) FROM trips)
ORDER BY distance_km DESC
LIMIT 10;

-- 4) Window function: evolução mensal da quilometragem
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', trip_date)::date AS month,
        SUM(end_km - start_km) AS total_km
    FROM trips
    GROUP BY DATE_TRUNC('month', trip_date)::date
)
SELECT
    month,
    total_km,
    SUM(total_km) OVER (ORDER BY month) AS accumulated_km,
    ROUND((total_km - LAG(total_km) OVER (ORDER BY month))
          / LAG(total_km) OVER (ORDER BY month) * 100, 1) AS growth_pct
FROM monthly
ORDER BY month;