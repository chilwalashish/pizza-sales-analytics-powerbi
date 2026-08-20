# 🍕 Pizza Store Sales Analytics & Executive Dashboard

An end-to-end data analytics project analyzing sales transactions, revenue distribution, and category performance for a pizza restaurant using SQL Server and Power BI.

---

## 📊 Dashboard Preview
![Dashboard Preview](dashboard_preview.png)

---

## 🎯 Executive Summary & Key KPIs
This project delivers executive-level visibility into store performance, identifying key revenue drivers and item-level demand:

* **Total Revenue:** $483.00
* **Total Orders:** 15
* **Total Pizzas Sold:** 28

---

## 📈 Core Business Insights
1. **Top Revenue Category:** The **Chicken** category led overall sales, generating **41.3% ($199.50)** of total revenue.
2. **Best Performing Item:** **The Barbecue Chicken Pizza** ranked #1 in individual revenue generation ($120.50).
3. **Category Contribution:** Veggie and Classic pizzas maintained strong consistent demand (27.2% and 16.0% respectively), while Supreme pizzas represent an opportunity for promotional upselling.

---

## 🛠️ Tech Stack & Concepts
* **Database Management:** Microsoft SQL Server (Relational Schema, Joins, Aggregations)
* **Business Intelligence:** Microsoft Power BI Desktop
* **Data Modeling:** Multi-table relational modeling across `orders`, `order_details`, `pizzas`, and `pizza_types`
* **DAX Formulations:** Row-context iterations, cross-table relationships, and distinct counts

---

## 🧮 DAX Measures Implemented

```dax
-- Total Revenue
Total Revenue = SUMX('order_details', 'order_details'[quantity] * RELATED('pizzas'[price]))

-- Total Orders
Total Orders = DISTINCTCOUNT('orders'[order_id])

-- Total Pizzas Sold
Total Pizzas Sold = SUM('order_details'[quantity])
```

---

## 📁 Repository Structure
```text
├── dashboard_preview.png                 # Dashboard canvas screenshot preview
├── Pizza_Sales_Analytics_Dashboard.pdf  # Exported printable executive report
├── Pizza_Sales_Analytics.pbix           # Power BI interactive workbook
├── pizza_sales_queries.sql              # SQL queries and database scripts
└── README.md                            # Comprehensive project documentation
```

---

## 🚀 How to Run Locally
1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/pizza-sales-analytics-powerbi.git
   ```
2. Open `Pizza_Sales_Analytics.pbix` in **Microsoft Power BI Desktop**.
3. View or execute queries in SQL Server using `PizzaDB.sql`.
