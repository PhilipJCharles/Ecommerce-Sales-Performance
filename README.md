# E-Commerce Sales Performance Report

## Project Overview

This project analyzes e-commerce sales performance using Excel, MySQL, and Power BI. The goal was to clean messy business data, model it in a relational database, run SQL analysis, and build an interactive Power BI report to track revenue, orders, product performance, profitability, and monthly sales trends.

## Dataset

The project uses six related tables:

| Table | Description |
|---|---|
| customers.csv | Customer profile and segment data |
| products.csv | Product catalog with category, brand, cost, and list price |
| orders.csv | Order-level transaction data |
| order_items.csv | Line-item sales data |
| expenses.csv | Monthly operating expense data |
| date_table.csv | Date dimension for time-based analysis |

## Tools Used

- Excel: data cleaning and preparation
- MySQL: database design, validation, and SQL analysis
- Power BI: data modeling and report visualization

## Data Cleaning

The raw dataset contained duplicate records, missing values, inconsistent text formatting, invalid dates, invalid discounts, negative quantities, invalid product costs, and broken relationships between tables.

Cleaning steps included:
- Removed duplicate customer, product, and order records.
- Standardized customer segments, product categories, order statuses, sales channels, and payment methods.
- Converted date fields into a consistent format.
- Cleaned numeric fields by removing dollar signs, extra spaces, blanks, and invalid text values.
- Validated quantities, discounts, product costs, product prices, and expense amounts.
- Filled missing product categories using a keyword-based lookup table instead of manual row-by-row editing.
- Flagged invalid values such as negative quantities, invalid discounts, and negative or zero unit costs.
- Flagged missing customer emails instead of deleting valid customer records.
- Filled missing signup dates using each customer’s first order date when available.
- Checked relationships between customers, orders, order items, and products to identify broken keys.

## MySQL Database Setup

After cleaning the Excel/CSV files, the cleaned datasets were loaded into MySQL for database modeling, validation, and analysis.

Database preparation included:
- Created relational tables for customers, products, orders, order_items, expenses, and date_table.
- Assigned appropriate data types for IDs, dates, prices, costs, discounts, quantities, and expense amounts.
- Defined primary keys and foreign key relationships between related tables.
- Resolved CSV-to-MySQL import issues such as date formatting, blank values, numeric formatting, and text compatibility.
- Validated table relationships before running SQL analysis.

## Data Validation

Validation checks were performed to confirm the cleaned data was ready for analysis.

Validation checks included:
- Checked for duplicate IDs in customer, product, order, order item, and date tables.
- Verified required fields such as customer_id, order_id, product_id, order_date, quantity, unit_price, and discount_pct.
- Confirmed business rules such as quantity > 0, discount_pct between 0 and 1, unit_price > 0, unit_cost > 0, and expense_amount >= 0.
- Checked that every order matched a valid customer.
- Checked that every order item matched a valid order and product.
- Reviewed unmatched or invalid records before analysis.

## Business Questions and SQL Analysis

After loading the cleaned datasets into MySQL, SQL queries were written to answer key business questions.

| Business Question | SQL Analysis |
|---|---|
| How much revenue did the business generate? | Calculated gross sales, discounts, and net sales |
| Which products performed best? | Ranked products, brands, and categories by units sold, net sales, and gross profit |
| What are monthly sales trends? | Analyzed monthly orders, units sold, and revenue |
| Which customer segments drive sales? | Compared revenue, order volume, and average order value by customer segment |
| How profitable is the business? | Calculated COGS, gross profit, and gross margin |
| What order statuses affect sales? | Compared completed, returned, cancelled, and unknown orders |

## Power BI Report

An interactive Power BI report was built using the cleaned and modeled e-commerce data.

Report pages included:
- Executive Overview
- Product & Profitability Analysis
- Customer & Order Analysis

### The report included:
- Cards for net sales, gross profit, gross margin, total orders, and average order value.
- Monthly revenue trend analysis using the date table.
- Product and category performance visuals.
- Customer segment analysis by revenue, order volume, and average order value.
- Order status analysis to compare completed, returned, and cancelled orders.
- Profitability analysis using COGS, gross profit, and gross margin.
- Slicers for year, product category, and customer segment.

## Report Screenshots

### Executive Overview
![Executive Overview](images/report_screenshots/executive_overview.png)

### Product & Profitability Analysis
![Product & Profitability Analysis](images/report_screenshots/product_profitability_analysis.png)

### Customer & Order Analysis
![Customer & Order Analysis](images/report_screenshots/customer_order_analysis.png)

## Key Findings

- Completed orders represented realized revenue and made up the majority of order activity, while returned and cancelled orders represented a smaller share of non-completed order activity.
- Office Supplies generated the highest net sales and gross profit, while Office Supplies and Clothing had the strongest gross margin percentages.
- Monthly sales increased near the holiday season, showing stronger completed net sales toward the end of the year.
- Consumer customers generated the highest completed net sales and order volume, while Home Office customers had the highest average order value.
- Gross profit and gross margin analysis showed how product costs affected profitability across products, brands, and categories.

