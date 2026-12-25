# ARDEN HOTEL — Data Dictionary

## 1. Overview

The ARDEN HOTEL database uses two main tables to support the analysis of the resort's business and financial performance:

1. `monthly_operations` — stores a summary of monthly operational activities and revenue.
2. `monthly_expenses` — stores monthly expense details by cost category.

Both tables use the monthly period (`month`) as a time reference to link operational and financial information.

**Database Management System:** PostgreSQL  
**Business Domain:** Hospitality  
**Data Type:** Simulated / Synthetic Dataset  
**Analysis Period:** January 2025 – December 2026

---

# 2. Table: `monthly_operations`

## 2.1 Table Description

The `monthly_operations` table stores a summary of ARDEN HOTEL's operational activities at the monthly level.

This table is used to analyze room utilization rates, room revenue, and revenue contributions from other services.

### Table Metadata

| Metadata | Description |
|---|---|
| Table Name | `monthly_operations` |
| Business Domain | Hotel Operations |
| Subject Area | Operational Performance & Revenue |
| Granularity | One record per month |
| Time Dimension | `month` |
| Expected Records | 24 monthly records |
| Primary Key | `month` |
| Main Purpose | Monitoring operational performance and revenue |

## 2.2 Column Definitions

| Column | Data Type* | Description | Business Meaning |
|---|---|---|---|
| `month` | DATE | Operational recording period | Analysis month reference |
| `available_room_nights` | INTEGER | Total rooms available in one period | Sellable room capacity |
| `rooms_sold` | INTEGER | Total rooms successfully sold | Room sales volume |
| `room_revenue` | NUMERIC | Total revenue from room sales | Primary accommodation revenue |
| `fnb_revenue` | NUMERIC | Total Food & Beverage revenue | Revenue from food and beverages |
| `other_revenue` | NUMERIC | Total revenue from other services | Additional revenue outside rooms and F&B |

*The data types above are conceptual documentation. Ensure the actual data types are checked in PostgreSQL before treating them as final specifications.*

## 2.3 Business Interpretation

**1. `available_room_nights`**

Represents the total room capacity available for sale during one month.

Example: If the resort has 120 rooms and a month has 30 days, the theoretical maximum capacity is:

`120 × 30 = 3,600 available room nights`

The actual figure may be lower if there are rooms unavailable due to maintenance or other operational reasons.

**2. `rooms_sold`**

Represents the total room-nights successfully sold, not the number of reservations or the number of guests.

**3. `room_revenue`**

Represents revenue generated from room sales during a given period.

**4. `fnb_revenue`**

Represents revenue from Food & Beverage services, such as restaurants, bars, or other food services.

**5. `other_revenue`**

Represents revenue from ancillary services, such as recreational facilities or other resort services as assumed in the dataset.

## 2.4 Derived Metrics

Several KPIs can be calculated from this table.

| Metric | Formula | Purpose |
|---|---|---|
| Occupancy Rate | `rooms_sold / available_room_nights` | Measures occupancy rate |
| ADR | `room_revenue / rooms_sold` | Measures average revenue per room sold |
| RevPAR | `room_revenue / available_room_nights` | Measures room revenue per available room |
| Total Revenue | `room_revenue + fnb_revenue + other_revenue` | Measures total monthly revenue |

Note: Occupancy Rate, ADR, and RevPAR should include division-by-zero handling when the denominator value is invalid.

---

# 3. Table: `monthly_expenses`

## 3.1 Table Description

The `monthly_expenses` table stores ARDEN HOTEL's expense details by cost category for each month.

Unlike `monthly_operations`, this table has more than one record per period because a single month has multiple expense categories.

This table is used to evaluate the cost structure, compare actuals against budget, and identify cost changes that require investigation.

### Table Metadata

| Metadata | Description |
|---|---|
| Table Name | `monthly_expenses` |
| Business Domain | Financial Operations |
| Subject Area | Expense Management & Budget Monitoring |
| Granularity | One record per month per expense category |
| Time Dimension | `month` |
| Expected Records | 144 records (24 months × 6 categories) |
| Candidate Composite Key | `month` + `expense_category` |
| Main Purpose | Expense monitoring and budget variance analysis |

## 3.2 Column Definitions

| Column | Data Type* | Description | Business Meaning |
|---|---|---|---|
| `month` | DATE | Expense recording period | Expense month reference |
| `expense_category` | VARCHAR | Expense category | Cost type classification |
| `actual_expense` | NUMERIC | Actual expense amount | Realized costs |
| `budget_expense` | NUMERIC | Budgeted expense amount | Planned costs |

*The data types above are conceptual documentation. Check the actual definitions in PostgreSQL.*

## 3.3 Expense Categories

The dataset uses six expense categories.

| Category | Description | Business Context |
|---|---|---|
| Payroll | Labor costs | Salaries and employee-related costs |
| Utilities | Utility costs | Electricity, water, and other utility needs |
| Maintenance | Maintenance costs | Facility upkeep and repairs |
| F&B Cost | Food & Beverage operating costs | Raw materials and F&B-related costs |
| Marketing | Marketing costs | Promotions and marketing activities |
| Other OPEX | Other operating expenses | Operating expenses that do not fall into other categories |

## 3.4 Business Interpretation

**1. `actual_expense`**

Indicates the amount of cost actually incurred within a specific category and period.

**2. `budget_expense`**

Indicates the budget allocation planned for the same category and period.

Both columns enable management to compare realized costs against the budget plan.

## 3.5 Derived Metrics

| Metric | Formula | Purpose |
|---|---|---|
| Expense Variance | `actual_expense - budget_expense` | Measures the difference between actuals and budget |
| Expense Variance % | `(actual_expense - budget_expense) / budget_expense × 100` | Measures the percentage deviation |
| Total Actual Expense | `SUM(actual_expense)` | Measures total actual expenses |
| Total Budget Expense | `SUM(budget_expense)` | Measures total budget |
| Budget Utilization | `actual_expense / budget_expense × 100` | Measures budget utilization |

Expense Variance Interpretation:

- Positive value: actual expenses exceed the budget.
- Negative value: actual expenses are below the budget.
- Zero value: actual expenses match the budget.

Being below budget does not automatically mean efficiency. It is necessary to check whether operational activities and service quality remain on target.

---

# 4. Relationship Between Tables

Both tables share the same time dimension, `month`.

However, they have different granularities.

| Table | Granularity | Example |
|---|---|---|
| `monthly_operations` | One row per month | January 2025 |
| `monthly_expenses` | One row per month per category | January 2025 – Payroll |

Conceptually, the relationship between the two tables can be illustrated as follows:

```text
          monthly_operations
          ------------------
          month (Primary Key)
          available_room_nights
          rooms_sold
          room_revenue
          fnb_revenue
          other_revenue
                   |
                   | month
                   |
                   | 1 : N
                   |
          monthly_expenses
          ----------------
          month
          expense_category
          actual_expense
          budget_expense
```

**Relationship:** One-to-Many

One record in `monthly_operations` can relate to multiple records in `monthly_expenses` for the same month.

This relationship enables combined analysis across revenue, operational activities, and expenses.

## 4.1 Important SQL Consideration

When combining both tables, do not directly sum revenue after joining on different granularities.

One operational record can join with six expense records. As a result, revenue values can be duplicated six times if aggregation is performed improperly.

The recommended approach is to aggregate the expense data by month first, then join it with the operational data.

Example:

```sql
WITH expense_summary AS (
    SELECT
        month,
        SUM(actual_expense) AS total_actual_expense,
        SUM(budget_expense) AS total_budget_expense
    FROM monthly_expenses
    GROUP BY month
)

SELECT
    o.month,
    o.available_room_nights,
    o.rooms_sold,
    o.room_revenue,
    o.fnb_revenue,
    o.other_revenue,
    e.total_actual_expense,
    e.total_budget_expense
FROM monthly_operations o
LEFT JOIN expense_summary e
    ON o.month = e.month
ORDER BY o.month;
```

---

# 5. Data Integrity & Business Rules

The following rules serve as the basis for data validation.

| Rule ID | Table | Business Rule |
|---|---|---|
| DQ-001 | `monthly_operations` | Each period has only one record |
| DQ-002 | `monthly_operations` | `available_room_nights` must be greater than zero |
| DQ-003 | `monthly_operations` | `rooms_sold` must not be negative or exceed available capacity |
| DQ-004 | `monthly_operations` | Revenue must not be negative |
| DQ-005 | `monthly_expenses` | The combination of `month` and `expense_category` must be unique |
| DQ-006 | `monthly_expenses` | Each month must have six expense categories |
| DQ-007 | `monthly_expenses` | Actual and budget values must not be negative |
| DQ-008 | Both Tables | Every expense period must have a corresponding operational period |

---

# 6. Analytical Scope & Limitations

This documentation explains the data structure for portfolio analysis purposes, not a complete accounting or hotel management system specification.

Several limitations should be noted:

1. Operational data uses monthly aggregation, so it cannot be used for per-reservation, per-room, or per-guest analysis.
2. Revenue data does not include transaction details, taxes, discounts, refunds, or sales channels.
3. Expense data does not include vendor details, invoices, transaction dates, or cost centers.
4. The relationship between revenue and expenses can only be analyzed at the monthly period level.
5. Operating Result calculated from both tables is only a simplified indicator based on available components, not a complete income statement.

---

## 7. Documentation Purpose

This data dictionary serves as a shared reference to:

- Understand the structure and meaning of each column.
- Determine the granularity of analysis.
- Write SQL queries consistently.
- Identify data validation rules.
- Avoid aggregation and metric interpretation errors.
- Support KPI development and management dashboards.

**Document Status:** Portfolio Documentation — Subject to verification against the actual PostgreSQL schema.