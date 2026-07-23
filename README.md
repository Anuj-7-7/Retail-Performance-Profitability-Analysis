# 🛒 Retail Performance & Profitability Analysis (End-to-End Analytics)

## 📌 Project Overview
This project focuses on analyzing retail sales data to understand **profitability drivers, regional performance, product trends, and the impact of discounting on business outcomes**.

The goal was to build an **end-to-end analytics pipeline** — starting from raw data cleaning to delivering **actionable business insights through an interactive Power BI dashboard**.

---

## 🎯 Objectives
- Analyze sales and profit trends across regions, categories, and time
- Identify high-performing and underperforming segments
- Evaluate the impact of discounts on profitability
- Provide data-driven recommendations for improving margins

---

## 🧰 Tech Stack
- **Python (Pandas)** → Data cleaning & preprocessing  
- **MySQL** → Data storage & exploratory analysis  
- **Power BI** → Dashboarding & business insights  
- **Excel (supporting)** → Quick validation & checks  

---

## 🔄 Project Workflow

### 1. Data Collection
- Used the **Global Superstore dataset (~50K+ records)**   -> https://www.kaggle.com/datasets/abbas829/global-superstore-sales-dataset
- Contains orders, customers, products, sales, profit, and discount details

---

### 2. Data Cleaning & Transformation (Python)
- Handled encoding issues and inconsistent column names  
- Converted date columns to proper format  
- Removed irrelevant/unknown fields  
- Created derived metrics:
  - **Profit Margin %**
  - **Discount Bands (0–5%, 5–10%, … 50%+)**

---

### 3. Data Storage & Analysis (MySQL)
- Loaded cleaned dataset into MySQL  
- Performed SQL-based analysis:
  - Region-wise profit analysis  
  - Category-wise performance comparison  
  - Discount vs Profit trend analysis  

---

### 4. Dashboard Development (Power BI)

Built a **4-page interactive dashboard**:

#### 📊 Page 1 — Executive Summary
- KPIs: Sales, Profit, Profit Margin, Orders, Loss Orders %
- Profit trends over time
- Category performance
- Key business insights

#### 🌍 Page 2 — Regional Analysis
- Region-wise profit comparison
- Geo map visualization
- Region × Category performance matrix
- Trend analysis by region

#### 📦 Page 3 — Product & Category Analysis
- Top & worst performing products
- Sub-category profitability
- Product-level Sales vs Profit scatter analysis
- Identification of loss-making products

#### 💸 Page 4 — Discount Impact Analysis
- Profit margin by discount bands
- Loss-making orders by discount levels
- Category sensitivity to discounting
- Regional impact of high-discount orders

---

## 📈 Key Insights

- Profitability declines significantly beyond **20% discount levels**
- Orders with **>30% discount consistently generate losses**
- **Furniture category** is highly sensitive to discounting
- High-discount orders contribute disproportionately to overall losses
- Certain regions drive the majority of profits, indicating geographic concentration

---

## 💡 Business Recommendations

- Cap discounts at **20%** to protect margins  
- Re-evaluate pricing strategy for low-margin categories (especially Furniture)  
- Focus on high-performing regions for expansion  
- Optimize product mix by reducing loss-making SKUs  

---

## 🚀 Project Outcome
- Built a **complete analytics pipeline** from raw data to insights  
- Gained hands-on experience with **Python, SQL, and Power BI integration**  
- Developed a **business-focused dashboard with actionable insights**  

---
## 🧠 Learnings
- Practical understanding of **data cleaning & preprocessing**
- Writing SQL queries for **business analysis**
- Designing **insight-driven dashboards (not just visuals)**
- Translating data into **decision-making insights**
