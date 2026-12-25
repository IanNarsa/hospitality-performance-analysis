# ARDEN Hotel
## Hotel Business Performance & Financial Analysis

**Portfolio Case Study | Business Analysis · Data Analytics · Financial Analysis**

> **Disclaimer:** ARDEN is a fictional case study created for learning and professional portfolio purposes. All operational and financial data are simulated, not actual data from any specific hotel or company.

---

## 1. Business Background

ARDEN is a fictional five-star hotel located in Bali, with a capacity of 120 rooms. Management wants to improve visibility into operational and financial performance through more structured data analysis.

Operational and expense data are available in two main sources, but have not yet been organized into managerial information that can be used consistently to evaluate business performance.

This case study uses monthly data covering the period **January 2025–December 2026**.

### Business Context

| Area | Description |
|---|---|
| Industry | Hospitality |
| Business Type | Luxury Resort |
| Location | Bali, Indonesia |
| Room Capacity | 120 rooms |
| Analysis Period | Jan 2025 – Dec 2026 |
| Data Sources | Monthly Operations & Monthly Expenses |
| Database | PostgreSQL |

---

## 2. Business Problems

Management needs a better understanding of the relationship between room sales performance, revenue, and operational expenses.

Several business questions need to be answered:

1. How do the resort's occupancy rate and revenue develop from month to month?
2. Is an increase in occupancy always followed by an increase in revenue?
3. How do room, F&B, and other service revenues contribute to total revenue?
4. Which expense category contributes the most to operational costs?
5. Are there indications of expense anomalies that require further investigation?
6. How can management use KPIs to monitor business performance regularly?

### Analytical Objectives

- Measure operational and revenue performance.
- Identify spending patterns and cost changes.
- Identify anomalies that require investigation.
- Provide a foundation for data-driven decision-making.
- Design a KPI monitoring framework for management needs.

---

## 3. Data Structure

The case study uses two main tables in PostgreSQL.

### A. Monthly Operations

Stores a summary of monthly operational activities.

| Column | Description |
|---|---|
| month | Operational period |
| available_room_nights | Total available rooms in room-nights |
| rooms_sold | Total rooms sold in room-nights |
| room_revenue | Room revenue |
| fnb_revenue | Food & Beverage revenue |
| other_revenue | Revenue from other services |

### B. Monthly Expenses

Stores monthly expenses by category.

| Column | Description |
|---|---|
| month | Expense period |
| expense_category | Cost category |
| actual_expense | Actual expenses |
| budget_expense | Budgeted expenses |

Expense categories analyzed:

- Payroll
- Utilities
- Maintenance
- F&B Cost
- Marketing
- Other OPEX

---

## 4. Data Preparation & Validation

Before conducting the analysis, the data must go through a validation process to ensure structural consistency and information integrity.

Initial validation includes:

| Validation | Purpose |
|---|---|
| Duplicate month | Ensures each period has only one operational record |
| Duplicate month/category | Ensures there are no duplicate cost categories within the same period |
| Expense category completeness | Ensures each month has all six expense categories |
| Operational value validation | Ensures operational values are non-negative and rooms sold do not exceed available capacity |
| Period consistency | Ensures expense data have corresponding operational periods |

**Validation Status:** All five initial checks produced zero records violating the validation rules.

The next stage is data profiling to understand value distributions, monthly variations, and the characteristics of each metric.

---

## 5. Business & Financial Metrics

The analysis uses a set of KPIs to measure business performance.

| KPI | Formula | Business Purpose |
|---|---|---|
| Occupancy Rate | Rooms Sold / Available Room Nights | Measures room utilization rate |
| ADR | Room Revenue / Rooms Sold | Measures average revenue per room sold |
| RevPAR | Room Revenue / Available Room Nights | Measures room revenue per available room |
| Total Revenue | Room + F&B + Other Revenue | Measures total revenue |
| Expense Variance | Actual Expense - Budget Expense | Measures the difference between actual and budgeted expenses |
| Operating Result | Total Revenue - Modeled Expenses | Measures a simplified operating result based on the available cost components |

**Measurement Note:** Operating Result in this case study is a simplified measure based on revenue and the six modeled expense categories. This figure should not be equated with EBITDA, GOP, or net profit because it does not include all accounting components that may be required.

---

## 6. Analytical Investigation

The analysis focuses on three main areas.

### A. Operational Performance

Analyzes:
- Monthly occupancy trends.
- Changes in ADR and RevPAR.
- The relationship between rooms sold and room revenue.
- The contribution of non-room revenue to total revenue.

**Key Business Question:**

Does an increase in room sales volume truly generate a proportional increase in revenue?

### B. Expense Performance

Analyzes:
- Actual costs by category.
- Comparison of actual expenses against budget.
- Month-to-month cost changes.
- Each category's contribution to total expenses.

**Key Business Question:**

Which cost categories require greater attention from management?

### C. Anomaly Investigation

The simulated dataset includes three cost-change scenarios that need to be investigated:

| Period | Expense Category | Simulated Change |
|---|---|---:|
| September 2025 | Utilities | +34% |
| February 2026 | Maintenance | +42% |
| July 2026 | Payroll | +19% |

These figures are anomaly scenarios embedded in the dataset, not a conclusion that waste or operational errors occurred.

Further investigation needs to consider:
- Changes in operational activity volume.
- Changes in supplier rates or prices.
- Increased labor requirements.
- Facility maintenance and repair schedules.
- Differences between actual and budgeted expenses.

---

## 7. Business Recommendations Framework

Final recommendations must be determined based on actual query and analysis results, not solely on the magnitude of numerical changes.

The recommendation framework used:

| Analytical Signal | Investigation | Potential Management Action |
|---|---|---|
| Occupancy increases, RevPAR stagnates | Examine changes in ADR and sales mix | Evaluate pricing and channel strategy |
| Utilities increase | Examine energy consumption, rates, and facility activity | Evaluate energy efficiency |
| Maintenance increases | Examine work orders and types of repairs | Evaluate preventive maintenance |
| Payroll increases | Examine headcount, overtime, and operational workload | Evaluate workforce planning |
| Negative expense variance | Examine causes of costs exceeding budget | Conduct a budget review |

---

## 8. Proposed Management Dashboard

The dashboard is designed to provide a performance summary for management.

**Executive KPI Overview**
- Occupancy Rate
- ADR
- RevPAR
- Total Revenue
- Total Expenses
- Operating Result

**Operational Performance**
- Monthly Occupancy Trend
- ADR and RevPAR Trend
- Revenue Composition

**Financial Performance**
- Actual vs Budget Expenses
- Expense Breakdown by Category
- Monthly Expense Variance

**Management Monitoring**
- Significant Monthly Changes
- Expense Anomaly Indicators
- Operational and Financial Trends

---

## 9. Technical Implementation

| Layer | Technology / Approach |
|---|---|
| Data Storage | PostgreSQL |
| Database Management | DBeaver |
| Data Validation | SQL |
| Data Profiling | SQL |
| Business Analytics | SQL |
| Visualization | BI Dashboard |
| Documentation | Markdown |

Analytical workflow:

`Source Data → PostgreSQL → Data Validation → Data Profiling → SQL Analysis → KPI Development → BI Dashboard → Business Recommendations`

---

## 10. Expected Deliverables

1. PostgreSQL database structure and setup scripts.
2. Data validation queries.
3. Data profiling and analytical SQL queries.
4. KPI definitions and business interpretation.
5. Business performance and financial analysis.
6. Management dashboard.
7. Business recommendations and monitoring framework.

---

## 11. Skills Demonstrated

**Business Analysis**
- Business problem identification.
- Translation of business questions into analytical requirements.
- KPI definition.
- Business interpretation and recommendation.

**Data Analytics**
- SQL-based data validation.
- Data profiling.
- Financial and operational metrics.
- Trend and variance analysis.

**System & Technical Understanding**
- Relational database structure.
- Data integrity and consistency.
- Analytical data workflow.
- BI reporting requirements.

---

## 12. Project Status & Limitations

This case study is designed as an end-to-end analytical portfolio project.

The initial database validation has been completed. Further profiling, analytical queries, dashboard development, and business interpretation should be documented as each stage is completed.

The dataset is simulated and does not represent actual hotel performance. Recommendations are analytical proposals, not verified operational improvements.

**Project Focus:** Demonstrating how business analysis, SQL, and data analytics can support operational monitoring and management decision-making in the hospitality industry.