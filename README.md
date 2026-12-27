# NovaCart Living — End-to-End Sales & Fulfillment Analytics

An end-to-end data pipeline and executive BI dashboard built for **NovaCart Living** using **PostgreSQL**, **dbt**, and **Power BI**. The project transforms raw order and customer data into analytics-ready marts and visualizes revenue, order volume, fulfillment SLA, and city-level performance.

## Architecture & Tech Stack
- **Database / Warehouse:** PostgreSQL (`staging_mart` schema)
- **Data Transformation & Modeling:** dbt (`fct_orders`, `dim_customers`)
- **BI & Visualization:** Power BI Desktop (Import mode + DAX)
- **Verification:** SQL-based KPI validation in PostgreSQL (pgAdmin)

## Key Metrics (Dashboard Snapshot)
- **Total Gross Revenue:** ₹31.20M
- **Total Orders:** 10K (`DISTINCTCOUNT('staging_mart fct_orders'[order_id])`)
- **Average Delivery Time:** 3.12 days
- **Order Status Breakdown:** ~83.92% Delivered, ~8.54% Returned, ~4.57% Cancelled, ~2.97% RTO
- **Top Revenue Cities:** Bengaluru, Delhi, Mumbai, Hyderabad

## Dashboard Highlights
- **KPI Cards:** Gross Revenue, Total Orders, Average Delivery Days
- **Revenue by City:** Horizontal bar chart highlighting top-performing markets
- **Order Status Breakdown:** Donut chart tracking fulfillment health
- **Interactive City Slicer:** Dynamic cross-filtering across all visuals

## Repository Structure
- `novacart-analytics/` — Project files including the Power BI dashboard (`.pbix`), dbt models, SQL KPI queries, and dashboard screenshot.

## How to Explore
1. Open the `.pbix` file in **Power BI Desktop** to interact with the city slicer and visuals.
2. Review the SQL KPI queries to see how dashboard metrics were reconciled against PostgreSQL (`staging_mart`).
