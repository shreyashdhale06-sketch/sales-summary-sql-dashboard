# SalesPulse – Sales Summary Dashboard

An interactive sales analytics dashboard backed by a fictional transaction dataset, paired with a documented SQL script demonstrating grouping and aggregation.

## Project objective
Turn raw sales transactions into business insights using SQL aggregate functions, `GROUP BY`, and `HAVING`, then present the summaries in an interactive dashboard.

## Features
- KPI cards: total revenue, distinct orders, average order value, and units sold.
- Monthly revenue trend with hover tooltips and keyboard navigation.
- Revenue share by product category.
- Regional revenue comparison.
- Top five products ranked by revenue.
- Monthly summary table.
- Region and category filters that update all dashboard visuals.
- Responsive layout and accessible chart text/keyboard support.

## Technologies
- SQL (SQLite-compatible)
- HTML5
- CSS3
- Vanilla JavaScript

## Files
```text
salespulse_project/
├── index.html
├── sales_summary.sql
└── README.md
```

## Run the dashboard
Open `index.html` directly in a browser, or use the Live Server extension in Visual Studio Code.

## Run the SQL script
The SQL script creates the `sales` table, inserts the fictional sample records, and executes seven documented summary queries.

Using SQLite:
```bash
sqlite3 salespulse.db
.read sales_summary.sql
```

You can also open `sales_summary.sql` in DB Browser for SQLite and execute it using the Execute SQL tab.

## SQL concepts demonstrated
- `SUM()` – total revenue and units sold.
- `AVG()` – average order value and average line value.
- `COUNT()` / `COUNT(DISTINCT ...)` – transaction and order counts.
- `MIN()` and `MAX()` – minimum and maximum unit/order values.
- `GROUP BY` – category, region, month, product, customer, and region-category summaries.
- `HAVING` – filters groups after aggregation.
- Common Table Expression (CTE) – computes order totals before regional average order value.

## Dataset notes
The included sample data is fictional and contains order-line records from January to December 2025. Each row represents one product line within an order. Revenue is calculated as `quantity * unit_price`. Order-level metrics use distinct order IDs or a grouped order-total CTE to avoid counting individual line items as separate orders.

The dashboard uses the same fictional records and computes the displayed summaries dynamically in JavaScript. The SQL file independently reproduces the corresponding aggregation logic.

## Author
Shreyash Dhale

BSc Computer Science

## Purpose
Created for academic learning and demonstration of SQL aggregation, data analysis, and dashboard design.
