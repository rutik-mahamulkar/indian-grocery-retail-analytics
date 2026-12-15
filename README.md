# 🛒 Indian Grocery Retail Analytics

## 📌 Project Overview

The **Indian Grocery Retail Analytics** project analyzes grocery retail sales data to understand business performance, customer purchasing behaviour, product sales, and store performance.

This project uses **MySQL and Power BI**. SQL is used to explore, clean-check, and analyze the dataset, while Power BI is used to present key performance indicators and business trends through an interactive, multi-page dashboard.

## 🎯 Project Objectives

- Analyze overall grocery sales and revenue performance.
- Identify high-performing products, categories, and brands.
- Understand customer purchasing behaviour and spending patterns.
- Compare sales performance across cities and stores.
- Analyze payment methods and discount patterns.
- Present findings through an interactive Power BI dashboard.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL 8.0 | Data exploration, validation checks, and SQL analysis |
| MySQL Workbench | Writing and executing SQL queries |
| Power BI | Interactive dashboards and data visualization |
| Power Query | Data transformation in Power BI |
| DAX | Analytical measures and dashboard calculations |

## 📂 Project Structure

```text
 grocery-retail-analytics-main/
 ├── Dashboard ScreenShots/
 │   ├── Customer Analysis.png
 │   ├── Sales overview.png
 │   └── Sales Product Analysis.png
 ├── Dataset/
 │   └── cleaned_grocery_data.csv
 ├── Documentation/
 │   └── Project_Insights.md
 ├── Power BI/
 │   └── Grocery Sales Executive Overview.pbix
 ├── Sql/
 │   └── Sql_project grocery.sql
 └── README.md
```

## 📊 Project Analysis

### 1. SQL Analysis – MySQL

The SQL analysis is performed on the `cleaned_grocery_data` table in the `retail_analytics` database. The SQL script is organized into nine phases:

1. **Data Understanding** – Explored dataset records, customers, cities, categories, stores, brands, and payment methods.
2. **Data Cleaning and Quality Checks** – Checked missing values, transaction IDs, quantities, prices, sales amounts, and city-name consistency.
3. **Exploratory Data Analysis (EDA)** – Examined revenue, transaction values, discounts, and purchasing patterns.
4. **Sales Analysis** – Analyzed sales by date, month, city, and payment method.
5. **Customer Analysis** – Explored customer spending, transaction frequency, and purchasing preferences.
6. **Product Analysis** – Analyzed product revenue, quantities, brands, and category performance.
7. **City and Store Analysis** – Compared store and city sales performance.
8. **Business Insights** – Used ranking and window-function queries to investigate business performance.
9. **Business Recommendations Analysis** – Examined revenue and discount contributions to identify potential areas for business improvement.

#### SQL Concepts Practiced

- SELECT, WHERE, GROUP BY, ORDER BY
- DISTINCT, LIMIT, HAVING
- Aggregate functions
- CASE WHEN
- Subqueries and Common Table Expressions (CTEs)
- Window functions
- ROW_NUMBER(), RANK(), DENSE_RANK()
- LAG() and LEAD()
- Date functions

### 2. Power BI Dashboard

Created a three-page interactive dashboard to monitor grocery retail performance.

**Page 1 – Sales Overview**
- Total Revenue
- Total Transactions
- Average Transaction Value
- Total Quantity Sold
- Revenue by City
- Monthly Revenue Trend

**Page 2 – Sales & Product Analysis**
- Total Revenue and Total Quantity
- Average Selling Price
- Total Products
- Quantity by Category
- Transactions by Weekday
- Revenue by Category
- Revenue by Payment Method

**Page 3 – Customer Analysis**
- Total Revenue and Total Transactions
- Average Transaction Value
- Unique Customers
- Top Customers by Transactions
- Top Customers by Revenue
- Digital vs. Non-Digital Transaction Analysis
- Revenue by Customer Age Group

Power Query was used for data transformation and DAX for analytical measures.

## 💡 Business Applications

The analysis can help grocery businesses:

- Identify high-performing products, brands, and categories.
- Understand customer purchasing and spending patterns.
- Monitor revenue and transaction performance over time.
- Compare performance across cities and stores.
- Evaluate payment-method and discount patterns.
- Support inventory planning and promotional decisions.

## 📁 Project Documentation

- `Documentation/Project_Insights.md` – Details the SQL analysis phases, Power BI dashboard pages, and potential business applications.
- `Sql/Sql_project grocery.sql` – SQL queries used for the analysis.
- `Power BI/Grocery Sales Executive Overview.pbix` – Interactive Power BI dashboard.

## 🚀 How to Explore This Project

1. Download or clone this repository.
2. Import the dataset into MySQL.
3. Create or select the `retail_analytics` database.
4. Ensure the table is named `cleaned_grocery_data`.
5. Open `Sql/Sql_project grocery.sql` in MySQL Workbench and execute the queries.
6. Open `Power BI/Grocery Sales Executive Overview.pbix` in Power BI Desktop to explore the dashboard.
7. Refer to the screenshots in `Dashboard ScreenShots/` for dashboard previews.

## 👨‍💻 Author

**Rutik Mahamulkar**

Aspiring Data Analyst

- GitHub: [rutik-mahamulkar](https://github.com/rutik-mahamulkar)
- LinkedIn: [rutikmahamulkar](https://linkedin.com/in/rutikmahamulkar)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
