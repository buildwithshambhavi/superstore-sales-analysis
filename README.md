# 🛒 Superstore Sales & Profit Analysis (SQL Project)

## 📌 Project Overview
This project analyzes the Sample Superstore dataset to evaluate business performance across regions, categories, and cities. The goal is to identify profitability drivers, loss-making segments, and the impact of discount strategies.

## 🛠 Tools Used
- MySQL
- SQL (Aggregation, Grouping, Filtering)
- Git & GitHub

## 📂 Dataset
The dataset contains 9,994 retail transaction records including:
- Region
- City
- Category & Sub-Category
- Sales
- Quantity
- Discount
- Profit

Each row represents a single product-level transaction.

---

## ✅ Data Validation Performed
- Checked for NULL values (none found)
- Verified row count (9,994 rows)
- Checked duplicate records
- Validated discount range (0% – 80%)
- Verified no negative sales values

---

## 📊 Key Business Insights (EDA)

- Total Sales: **$2.29M**
- Total Profit: **$286K**
- Overall Profit Margin: **12.47%**

### 🔹 Regional Insights
- West & East contribute ~70% of total profit
- Central region underperforms due to Furniture losses

### 🔹 Category Insights
- Technology and Office Supplies drive high margins
- Furniture category has weak profitability

### 🔹 Discount Impact
- Discounts above 20% significantly reduce profit
- Discounts ≥30% result in negative average profit

### 🔹 City-Level Insights
- Philadelphia and Houston generate high revenue but operate at losses
- New York and Los Angeles are strong profit centers

---

## 📁 Project Structure

01_database_setup.sql
02_data_validation.sql
03_exploratory_data_analysis.sql


---

## 🚀 Next Steps
- Advanced SQL Analysis (Window Functions, Ranking)
- Power BI Dashboard Development
- Business Recommendations & Final Reporting