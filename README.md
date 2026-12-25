# ARDEN HOTEL — Hospitality Business & Financial Analytics

Independent portfolio project using simulated data only. ARDEN HOTEL is a fictional 120-room luxury resort in Bali.

## Project Overview

- **Period:** January 2025 – December 2026 (24 months)
- **Currency:** IDR
- **Database:** PostgreSQL (`arden_hotel`, managed via DBeaver)
- **Tables / Datasets:**
  - `monthly_operations` (`monthly_operations.csv`): 24 rows, one per month
  - `monthly_expenses` (`monthly_expenses.csv`): 144 rows, one per month per expense category
- **Tools & Stack:** PostgreSQL, DBeaver, Python (`pandas`, `matplotlib`, `seaborn`, `scipy`), Excel

## Repository Structure & Documentation

- **Business Context & Objectives:** [Business Scenario.md](./Business%20Scenario.md)
- **Data Dictionary & Schema:** [Metadata.md](./Metadata.md)
- **Detailed Exploratory & Statistical Analysis:** [exploratory_data_analysis.ipynb](./exploratory_data_analysis.ipynb)
- **Financial Model:** [arden_operating_financial_model.xlsx]([./arden_operating_financial_model.xlsx](https://docs.google.com/spreadsheets/d/1hhUMsimRVUxFp7ZyO5r-FnA-H8-fIQpi/edit?usp=sharing&ouid=100734389742048214434&rtpof=true&sd=true))
- **SQL Scripts:**
  - [01_database_setup_postgresql.sql](./01_database_setup_postgresql.sql)
  - [02_data_validation_postgresql.sql](./02_data_validation_postgresql.sql)
  - [03_analysis_queries_postgresql.sql](./03_analysis_queries_postgresql.sql)

## Detailed Analysis & Findings

- **Full Technical Analysis:** All data quality checks (missing values & IQR outliers), occupancy and revenue trend visualizations, budget variance analysis, expense volatility (CV), correlation tests, 12-month scenario projections, and statistical audit details are documented in [exploratory_data_analysis.ipynb](./exploratory_data_analysis.ipynb).
- **Executive Insights & Presentation Deck:** For the executive summary, key business insights, and strategic recommendations, view the presentation deck: **[Presentation Deck](https://canva.link/yqg0lugfrvizo79)**.

## PostgreSQL Setup

1. Create database `arden_hotel` in PostgreSQL.
2. Connect to it in DBeaver.
3. Execute `01_database_setup_postgresql.sql`.
4. Execute `02_data_validation_postgresql.sql`.
5. Continue with `03_analysis_queries_postgresql.sql`.

## KPI Definitions

- **Occupancy Rate:** `rooms_sold / available_room_nights`
- **ADR:** `room_revenue / rooms_sold`
- **RevPAR:** `room_revenue / available_room_nights`
- **Budget Variance:** `actual_expense - budget_expense` (positive means overspend)
- **Simplified Operating Result:** `total_revenue` less the six modeled expense categories. It is not audited EBITDA, GOP, or statutory profit.
