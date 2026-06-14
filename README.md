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

---

## 🔬 Advanced Analytical Queries (Window Functions & CTEs)

This section demonstrates advanced SQL capabilities including ranking functions, cumulative calculations, common table expressions (CTEs), and statistical distribution analysis.

### Techniques Used

| Technique | Purpose |
|-----------|---------|
| **RANK() OVER (PARTITION BY ...)** | Rank cities by profitability within each region |
| **Common Table Expressions (CTE)** | Simplify complex multi-step calculations |
| **SUM() OVER (ORDER BY ...)** | Calculate cumulative running totals |
| **SUM() OVER ()** | Compute overall totals for contribution percentages |

---

### 📊 Analyses Performed

#### 1️⃣ Regional City Profit Ranking (RANK + PARTITION BY)
- Ranked all 531+ cities by total profit **within each region separately**
- Identified the strongest profit centers per region:
  - **East:** New York City ($62K profit) dominates the region
  - **West:** Los Angeles ($30K), Seattle ($29K), San Francisco ($17K)
  - **Central:** Detroit leads surprisingly despite region weakness
  - **South:** Atlanta is the primary profit driver
  
#### 2️⃣ Top/Bottom 3 Cities Per Region (CTE + RANK Filtering)
- Filtered ranked results to show only **top 3 performers** and **bottom 3 loss-makers** per region
- Key loss findings:
  - **Central:** Houston (-$10K), San Antonio (-$7K), Chicago (-$6.5K)
  - **East:** Philadelphia (-$13.8K) — single worst city in East region
  - **West:** Louisville (-$3.4K), Phoenix (-$2.8K)
  
#### 3️⃣ Profit Contribution % Using Window Function
- Calculated each region's share of **total company profit** without subqueries:
  - West: **37.86%**
  - East: **31.96%**
  - South: **16.32%**
  - Central: **13.86%**

#### 4️⃣ Cumulative Sales Analysis (Running Total)
- Calculated **running total of sales** across regions ordered by performance
- Shows how sales accumulate progressively from highest to lowest performing regions

#### 5️⃣ Pareto (80/20) Profit Concentration Analysis ⭐
- Applied Pareto principle to city-level profitability
- **Critical Finding:** Only **17 cities (~3% of all cities)** generate approximately **80% of total company profit**
- Profitability is heavily concentrated in major metro areas: NYC, LA, Seattle, San Francisco, Detroit
- **Business Risk:** Company has significant geographic concentration risk — underperformance in these few cities would drastically impact overall profitability
- Demonstrated understanding that dataset contains negative values causing cumulative % to exceed 100%

---

## 💡 Key Business Insights from Advanced Analysis

| Insight | Impact |
|---------|--------|
| NYC generates more profit than bottom 50 cities combined | Extreme concentration risk |
| Detroit outperforms expectations despite weak Central region | Hidden opportunity market |
| Philadelphia's -$13.8K loss is worst in East | Requires urgent pricing review |
| ~80% of profit from <3% of cities | Diversification needed |

---

## 🚀 Next Steps
- Build interactive Power BI dashboard for executive reporting
- Add visual KPI tracking and drill-down analysis
- Publish final business summary report