# E-Commerce Retail Sales Dashboard

An interactive Power BI dashboard built to analyze e-commerce sales performance, category trends, order fulfillment status, customer ratings, and discount patterns.

## Dashboard Preview

![E-Commerce Retail Sales Dashboard](images/dashboard-overview.png)

## Key KPIs & Visuals

- **KPI Cards:** Total Units (`24K`), Total Orders (`12K`), AVG Unit Price (`61.52`), and Average Rating (`3.90`).
- **Units Sold by Category:** Horizontal bar chart comparing unit volume across all 8 product categories (*Home & Kitchen*, *Books*, *Fashion*, *Toys*, *Beauty*, *Grocery*, *Electronics*, and *Sports*).
- **Units by Order Status:** Donut chart breaking down orders across *Delivered* (`55.16%`), *Shipped* (`15.12%`), *Pending* (`11.63%`), *Cancelled* (`9.86%`), and *Returned* (`8.23%`).
- **Category Summary Table:** Clean, scrollbar-free category table displaying **Units Sold**, **Avg Discount %**, **Avg Rating**, and **Unit Price (USD)** with custom headers and formatting.

## Key Insights

- **Top Volume Category:** *Home & Kitchen* leads in units sold (`3,162` units), followed closely by *Books* (`3,077`) and *Fashion* (`3,049`).
- **Highest Total Unit Price:** *Electronics* accounts for the highest combined unit price (`1,96,805.53` USD), followed by *Home & Kitchen* (`1,46,174.15` USD) and *Sports* (`1,17,092.79` USD).
- **Order Fulfillment:** Over half of all units (`55.16%` / `13K`) are **Delivered**, while cancellations (`9.86%`) and returns (`8.23%`) together make up around `18%`.
- **Pricing & Ratings:** Overall average customer rating is **`3.90`** across all categories, with an average discount of **`6.87%`**.

## Dataset & Tools Used

- **Dataset:** E-commerce retail dataset (`public products` table, `12,000` orders / `24,225` total units sold).
- **Tools:** Power BI Desktop, DAX, Custom Formatting (`0.00"%"`), and PostgreSQL/SQL.

## How to Use

1. Download or clone this repository.
2. Open `ecommerce_retail_dashboard.pbix` in **Power BI Desktop**.
3. Click on any category bar, order status slice, or table row to cross-filter the entire dashboard interactively.
