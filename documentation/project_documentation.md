# Fleet Analytics - Documentação do Projeto

## 1. Objetivo
Projeto de portfólio que simula a operação de uma frota de veículos fictícia, usando SQL e Power BI para analisar uso, consumo e custos de manutenção.
Todos os dados são fictícios.

## 2. Ferramentas
PostgreSQL 17, pgAdmin 4, Power BI, VS Code, Git e GitHub.

## 3. Registro de desenvolvimento

### Etapa 1 - Ambiente
- Banco de dados `fleet_analytics` criado no pgAdmin 4.
- Pasta do projeto criada no VS Code, com as subpastas `data`, `sql`, `dashboard` e `documentation`.
- Conexão validada com a consulta `SELECT current_database(), version();`, que retornou `fleet_analytics` e PostgreSQL 17.5.


### Etapa 2 - Modelagem e criação das tabelas
- Script `sql/01_create_tables.sql` criado e executado no banco `fleet_analytics`.
- Tabelas: `vehicles` (cadastro dos veículos), `trips` (viagens) e `maintenance` (manutenções).
- Relacionamentos: cada viagem e cada manutenção pertence a um veículo, por meio da chave estrangeira `vehicle_id`. Um veículo pode ter várias viagens e várias manutenções.
- Regras de integridade: placa única, `end_km` maior que `start_km`, litros de combustível maiores que zero e custo de manutenção maior ou igual a zero.


### Etapa 3 - Carga de dados fictícios
- Script `sql/02_insert_data.sql` criado e executado.
- `vehicles`: 12 veículos (4 carros, 4 vans e 4 caminhões), inseridos manualmente.
- `trips`: 480 viagens (40 por veículo) em 2026, geradas com `generate_series()` e `random()`.
- `maintenance`: 48 manutenções (4 por veículo) em 2026, geradas da mesma forma.
- O consumo (km/L) varia por tipo de veículo, com uma variação aleatória de ±15%.
- A função `setseed(0.42)` torna a geração reproduzível.
- Validação: `COUNT(*)` retornou 12, 480 e 48 linhas.


### Etapa 4 - Consultas SQL básicas
- Script `sql/03_basic_queries.sql` com 7 consultas.
- Conceitos praticados: `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `GROUP BY`, funções de agregação (`COUNT`, `SUM`, `AVG`) e `HAVING`.
- Veículo mais utilizado em quilometragem total: `vehicle_id` 7.
- Veículos com custo total de manutenção acima de R$ 7.000: `vehicle_id` 1 (R$ 8.261,32) e `vehicle_id` 3 (R$ 7.971,79).


### Etapa 5 - Consultas com JOIN
- Script `sql/04_joins.sql` com 3 consultas.
- `INNER JOIN` entre `trips` e `vehicles`, e entre `maintenance` e `vehicles`, usando a chave estrangeira `vehicle_id`.
- Uso, quilometragem e custo de manutenção por veículo, agora identificados por placa, marca e modelo.
- Veículo com maior quilometragem: FLT1A07 (Fiat Ducato). Maior custo de manutenção: FLT1A01 (Fiat Fiorino).


### Etapa 6 - Consultas SQL avançadas
- Script `sql/05_advanced_queries.sql` com 4 consultas.
- Conceitos praticados: CTEs, `CASE WHEN`, subqueries e window functions (`AVG() OVER`, `SUM() OVER`, `LAG()`).
- Custo de manutenção por km: calculado com duas CTEs (km por veículo e custo por veículo), juntadas ao final. Maior custo por km: FLT1A01 (Fiat Fiorino).
- Consumo (km/L) de cada veículo comparado à média do seu tipo, classificado como "Abaixo da média" ou "Na média ou acima".
- Evolução mensal da quilometragem, com total acumulado e crescimento percentual em relação ao mês anterior.


### Etapa 7 - Views para o Power BI
- Script `sql/06_views.sql` criado e executado.
- `vw_vehicle_summary`: uma linha por veículo, com viagens, km total, consumo (km/L), custo de manutenção e custo por km.
- `vw_monthly_operation`: viagens, km e combustível por mês.
- `vw_maintenance_detail`: manutenções com os dados do veículo.
- Decisão técnica: o Power BI lê views em vez das tabelas, mantendo a lógica de negócio no banco.