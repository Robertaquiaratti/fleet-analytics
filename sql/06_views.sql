-- Fleet Analytics: views para o Power BI

-- 1) Resumo por veículo: uso, consumo e custo de manutenção
CREATE OR REPLACE VIEW vw_vehicle_summary AS
WITH trips_agg AS (
    SELECT
        vehicle_id,
        COUNT(*)                 AS total_trips,
        SUM(end_km - start_km)   AS total_km,
        SUM(fuel_liters)         AS total_liters
    FROM trips
    GROUP BY vehicle_id
),
maint_agg AS (
    SELECT
        vehicle_id,
        COUNT(*)                 AS total_maintenances,
        SUM(maintenance_cost)    AS total_cost
    FROM maintenance
    GROUP BY vehicle_id
)
SELECT
    v.vehicle_id,
    v.plate,
    v.brand,
    v.model,
    v.year,
    v.vehicle_type,
    t.total_trips,
    t.total_km,
    t.total_liters,
    ROUND(t.total_km / t.total_liters, 2) AS km_per_liter,
    m.total_maintenances,
    m.total_cost,
    ROUND(m.total_cost / t.total_km, 4)   AS cost_per_km
FROM vehicles v
INNER JOIN trips_agg t ON t.vehicle_id = v.vehicle_id
INNER JOIN maint_agg m ON m.vehicle_id = v.vehicle_id;

-- 2) Operação por mês: viagens, km e combustível
CREATE OR REPLACE VIEW vw_monthly_operation AS
SELECT
    DATE_TRUNC('month', trip_date)::date AS month,
    COUNT(*)                             AS total_trips,
    SUM(end_km - start_km)               AS total_km,
    SUM(fuel_liters)                     AS total_liters
FROM trips
GROUP BY DATE_TRUNC('month', trip_date)::date;

-- 3) Manutenções com os dados do veículo (para custos por tipo de manutenção)
CREATE OR REPLACE VIEW vw_maintenance_detail AS
SELECT
    m.maintenance_id,
    v.plate,
    v.brand,
    v.model,
    v.vehicle_type,
    m.maintenance_date,
    m.maintenance_type,
    m.maintenance_cost
FROM maintenance m
INNER JOIN vehicles v ON v.vehicle_id = m.vehicle_id;