# 📊 Retail Sales Analytics Dashboard

An end-to-end **Retail Sales Analytics** project built using **Python, MySQL, SQL, and Power BI**. The project demonstrates the complete data analytics workflow, including data cleaning, exploratory data analysis (EDA), SQL-based business analysis, and interactive dashboard creation to generate actionable business insights.

---

## 🚀 Project Overview

Retail businesses generate large volumes of transactional data every day. This project analyzes a retail sales dataset containing nearly **10,000 transactions** to identify sales trends, customer behavior, product performance, and profitability.

The workflow includes:

- Data Cleaning & Preprocessing using Python
- Exploratory Data Analysis (EDA)
- Feature Engineering
- SQL Business Analysis using MySQL
- Interactive Dashboard using Power BI

---

## 📂 Dataset

- **Dataset:** Superstore Sales Dataset
- **Records:** 9,994
- **Orders:** Retail Orders
- **Customers:** Multiple Customer Segments
- **Products:** Office Supplies, Furniture, Technology
- **Regions:** Central, East, South, West

---

## 🛠️ Tech Stack

- **Python**
  - Pandas
  - NumPy
  - Matplotlib
  - Seaborn

- **Database**
  - MySQL

- **SQL**
  - Aggregations
  - GROUP BY
  - HAVING
  - CASE Statements
  - Common Table Expressions (CTEs)
  - Window Functions
  - Ranking Functions

- **Visualization**
  - Power BI
  - DAX

- **Version Control**
  - Git
  - GitHub

---

# 📁 Project Structure

```
Retail-Sales-Analytics/
│
├── dataset/
│   └── clean_superstore.csv
│
├── python/
│   ├── clean_dataset.py
│   ├── check_dataset.py
│   ├── eda.py
│   └── importtomysql.py
│
├── sql/
│   └── analysis.sql
│
├── powerbi/
│   └── Retail_Sales_Dashboard.pbix
│
├── images/
│   └── dashboard.png
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

# ⚙️ Workflow

```
Raw Dataset
      │
      ▼
Data Cleaning (Python)
      │
      ▼
Feature Engineering
      │
      ▼
Exploratory Data Analysis
      │
      ▼
Export Clean Dataset
      │
      ▼
MySQL Database
      │
      ▼
SQL Business Analysis
      │
      ▼
Power BI Dashboard
      │
      ▼
Business Insights
```

---

# 📈 Dashboard

> Interactive Power BI dashboard showing sales, profit, customer segments, regional performance, and key business KPIs.

![Retail Sales Dashboard](images/dashboard.png)

---

# 📊 SQL Analysis

The project includes **25+ business-focused SQL queries** covering:

- Total Sales & Profit
- Customer Analysis
- Product Analysis
- Sales by Category
- Sales by Region
- Monthly Sales Trends
- Profitability Analysis
- Discount Analysis
- Top Customers
- Top Products

### SQL Concepts Covered

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- CASE Statements
- Window Functions
- CTEs
- Ranking Functions
- Running Totals
- Percentage Contribution

---

# 📌 Key Business Insights

- Technology category generated the highest sales revenue.
- Consumer segment contributed the largest share of total sales.
- West region recorded the highest overall profit.
- Heavy discounts negatively impacted profitability.
- A small percentage of products generated a significant portion of total revenue.
- Certain products consistently incurred losses despite high sales.

---

# 📷 Power BI Dashboard Features

- KPI Cards
  - Total Sales
  - Total Profit
  - Total Orders
  - Average Order Value

- Interactive Filters
  - Region
  - Category
  - Segment
  - Year

- Visualizations
  - Monthly Sales Trend
  - Sales by Category
  - Sales by Region
  - Top Products
  - Top Customers
  - Profit Distribution

---

# 📚 Learning Outcomes

Through this project, I learned:

- Data Cleaning using Python
- Feature Engineering
- Exploratory Data Analysis
- Writing optimized SQL queries
- Window Functions & CTEs
- Business Intelligence using Power BI
- Dashboard Design
- Data Storytelling
- Git & GitHub Workflow

---

# ▶️ How to Run the Project

### Clone the Repository

```bash
git clone https://github.com/yourusername/Retail-Sales-Analytics.git
```

---

### Install Dependencies

```bash
pip install -r requirements.txt
```

---

### Run Python Scripts

```bash
python python/clean_dataset.py
```

```bash
python python/eda.py
```

```bash
python python/importtomysql.py
```

---

### Execute SQL Queries

Open MySQL Workbench and run:

```
sql/analysis.sql
```

---

### Open Dashboard

Open:

```
powerbi/Retail_Sales_Dashboard.pbix
```

using Power BI Desktop.

---

# 📌 Future Improvements

- Sales Forecasting using Machine Learning
- Customer Segmentation (RFM Analysis)
- Churn Prediction
- Inventory Optimization
- Interactive Web Dashboard using Streamlit
- Automated ETL Pipeline

---

# 📦 Requirements

```
pandas
numpy
matplotlib
seaborn
mysql-connector-python
jupyter
```

---



---


