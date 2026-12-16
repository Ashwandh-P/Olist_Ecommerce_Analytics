# Olist E-commerce Sales & Customer Analytics

## Project Overview

An end-to-end data analytics project using the **Brazilian E-Commerce Public Dataset by Olist**.

The objective is to analyze sales performance, customer behavior, product categories, payment methods, delivery performance, and customer satisfaction to identify business trends and actionable insights.

## Tools Used

| Tool | Purpose |
|---|---|
| Excel | Data cleaning and Power Query |
| PostgreSQL | Data validation and SQL analysis |
| Python | Exploratory Data Analysis using Pandas, NumPy, Matplotlib, and Seaborn |
| Power BI | Interactive dashboards and business reporting |

## Project Workflow

1. Data cleaning and preparation using Excel and Power Query.
2. Data import and validation using PostgreSQL.
3. SQL-based business analysis.
4. Python exploratory data analysis.
5. Data visualization using Python and Power BI.
6. Business insights and recommendations.

## Key Findings

| KPI | Result |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Delivery Rate | 97.02% |
| Cancellation Rate | 0.63% |
| Delivered-order Payment Revenue | R$15,422,461.77 |
| Average Order Value | R$159.86 |
| Late Delivery Rate | 8.11% |
| Average Delivery Duration | 12.56 days |

## Python EDA

The Python analysis includes:

- Monthly orders, revenue, and average order value.
- Customer and regional analysis.
- Product category and seller performance.
- Delivery time and logistics analysis.
- Payment and customer review analysis.
- Correlation analysis.

## Power BI Dashboard

The interactive dashboard contains four analytical sections:

### 1. Executive Overview
![Executive Overview](powerbi/screenshots/01_executive_overview.png)

### 2. Sales & Product Analysis
![Sales and Product Analysis](powerbi/screenshots/02_sales_product_analysis.png)

### 3. Customer & Regional Analysis
![Customer and Regional Analysis](powerbi/screenshots/03_customer_regional_analysis.png)

### 4. Delivery & Customer Satisfaction
![Delivery and Customer Satisfaction](powerbi/screenshots/04_delivery_customer_satisfaction.png)

**Power BI Report:** [View PDF Dashboard](powerbi/Olist_Ecommerce_Visualization.pdf)

## Project Structure

```text
Olist-Ecommerce-Analytics/
│
├── data/           # Original dataset documentation
├── processed/      # Cleaned dataset documentation
├── excel/          # Excel data cleaning documentation
├── sql/            # SQL scripts and analysis
├── python/         # EDA notebook, charts, and findings
├── powerbi/        # Power BI report and screenshots
└── reports/        # Project reports
```

## Dataset

**Brazilian E-Commerce Public Dataset by Olist**

The dataset is publicly available on Kaggle and contains information about customers, orders, products, sellers, payments, reviews, and geolocation.

The original and processed CSV datasets are stored separately in Google Drive and are not included in this repository because of their size.

## Skills Demonstrated

- Data Cleaning and Transformation
- SQL Querying and Business Analysis
- Exploratory Data Analysis
- Data Visualization
- KPI Development
- Business Insights and Reporting
