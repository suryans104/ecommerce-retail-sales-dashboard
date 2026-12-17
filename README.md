# E-Commerce Retail Sales Dashboard

An interactive Power BI dashboard built to analyze e-commerce sales performance, product category trends, order fulfillment status, customer ratings, and discount behavior.

## Dashboard Preview & Report

- **Dashboard PDF:** [View Dashboard PDF](ecommerce_retail_dashboard.pdf) *(replace with your exact uploaded PDF filename if different)*
- **Power BI File:** `ecommerce_retail_dashboard.pbix`

## Repository Contents

- `ecommerce_retail_dashboard.pbix` — Interactive Power BI dashboard with cross-filtering and custom formatting
- `ecommerce_sales_analysis.sql` — SQL table creation, aggregations, views, and analytical queries (`Q1`–`Q11`)
- `products.csv` — E-commerce retail dataset *(replace with your exact CSV filename if different)*
- Exported PDF preview of the dashboard

## Key KPIs & Visuals

- **KPI Cards:** Total Units (`24K`), Total Orders (`12K`), AVG Unit Price (`61.52`), and Average Rating (`3.90`)[cite: 1]
- **Units Sold by Category:** Horizontal bar chart across *Home & Kitchen*, *Books*, *Fashion*, *Toys*, *Beauty*, *Grocery*, *Electronics*, and *Sports*[cite: 1]
- **Units by Order Status:** Donut chart showing order share across *Delivered* (`55.16%`), *Shipped* (`15.12%`), *Pending* (`11.63%`), *Cancelled* (`9.86%`), and *Returned* (`8.23%`)[cite: 1]
- **Category Summary Table:** Displays **Units Sold**, **Avg Discount %** (`0.00"%"`), **Avg Rating**, and **Unit Price (USD)** with clean visual headers[cite: 1]

## Key Insights

- **Top Volume Category:** *Home & Kitchen* leads in units sold (`3,162` units), followed by *Books* (`3,077`) and *Fashion* (`3,049`)[cite: 1].
- **Highest Total Unit Price:** *Electronics* leads in total unit price (`1,96,805.53` USD), followed by *Home & Kitchen* (`1,46,174.15` USD) and *Sports* (`1,17,092.79` USD)[cite: 1].
- **Order Fulfillment:** *Delivered* makes up `55.16%` (`13K`) of total units, while *Cancelled* (`9.86%`) and *Returned* (`8.23%`) account for `18.09%` combined[cite: 1].
- **Pricing & Ratings:** Overall average rating is `3.90` and average discount is `6.87%`[cite: 1].

## How to Use

1. Clone or download this repository.
2. Open the `.pbix` file in **Power BI Desktop**.
3. Click on any category, order status slice, or table row to cross-filter visuals interactively.
