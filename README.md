# Fleet Analytics | Análise de Dados de Frotas

Projeto de análise de dados desenvolvido para simular o cenário operacional de uma empresa de gestão de frotas, transformando dados de veículos, viagens, consumo de combustível e manutenção em informações relevantes para a tomada de decisões.

## Sobre o projeto

O Fleet Analytics tem como objetivo analisar indicadores operacionais de uma frota de veículos, identificando padrões de utilização, custos de manutenção e eficiência de consumo.

A proposta é utilizar SQL para estruturar, consultar e transformar os dados, além de ferramentas de visualização para apresentar os resultados de forma clara e acessível.

## Objetivos de negócio

O projeto busca responder a perguntas como:

- Quais veículos apresentam a maior quilometragem?
- Quais veículos possuem os maiores custos de manutenção?
- Como está a eficiência do consumo de combustível?
- Como os indicadores operacionais evoluem ao longo dos meses?
- Quais categorias de manutenção representam os maiores gastos?

## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| PostgreSQL | Criação e gerenciamento do banco de dados |
| SQL | Consultas, relacionamentos, agregações e criação de Views |
| pgAdmin 4 | Administração e consulta do banco de dados |
| Power BI | Desenvolvimento do dashboard (em andamento) |
| CSV | Exportação e organização dos dados analíticos |
| Git e GitHub | Versionamento e documentação do projeto |

## Indicadores analisados

Os dados utilizados no projeto apresentam os seguintes resultados:

- **480 viagens** analisadas.
- **104.567 km** percorridos.
- **7,08 km/L** de consumo médio.
- **R$ 69.450,49** em custos de manutenção.

## Dashboard interativo

Atualmente, o projeto conta com uma demonstração interativa desenvolvida no Claude, permitindo explorar os indicadores operacionais e visualizar os principais resultados da análise.

[**Acessar Dashboard Interativo – Fleet Analytics**](file:///C:/Users/Rober/Downloads/fleet_analytics_dashboard.html)

### Power BI

O desenvolvimento do dashboard em Power BI ainda está em andamento. O arquivo `.pbix` disponível na pasta `dashboard/` representa uma versão de trabalho e não uma entrega finalizada.

## Estrutura do projeto

```text
fleet-analytics/
│
├── dashboard/
│   └── fleet_analytics.pbix
│
├── data/
│   ├── vw_maintenance_detail.csv
│   ├── vw_monthly_operation.csv
│   └── vw_vehicle_summary.csv
│
├── documentation/
│   └── project_documentation.md
│
└── sql/
    ├── 01_create_tables.sql
    ├── 02_insert_data.sql
    ├── 03_basic_queries.sql
    ├── 04_joins.sql
    ├── 05_advanced_queries.sql
    └── 06_views.sql
```

## Banco de dados e consultas SQL

O banco de dados foi desenvolvido em PostgreSQL, com tabelas relacionadas para representar veículos, viagens e manutenções.

Os scripts SQL estão organizados por etapas:

1. Criação das tabelas.
2. Inserção dos dados.
3. Consultas básicas.
4. Relacionamentos entre tabelas (JOINs).
5. Consultas avançadas.
6. Criação de Views para análise dos indicadores.

## Observações

Este é um projeto de portfólio desenvolvido com dados fictícios, exclusivamente para fins de aprendizado e demonstração de conhecimentos em análise de dados, SQL e visualização de informações.

---

**Desenvolvido por Roberta Ferreira Quiaratti**
