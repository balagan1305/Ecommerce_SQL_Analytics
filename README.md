# E-Commerce Business Intelligence & Sales Analytics

A MySQL-based Business Intelligence project analyzing the Brazilian Olist E-Commerce dataset to uncover sales trends, customer behavior, product performance, seller performance, payment patterns, delivery operations, customer satisfaction, and geographic sales insights.

## Project Overview

This project transforms raw e-commerce data into meaningful business insights using SQL, MySQL, Python, and Streamlit.

It demonstrates practical Data Analytics and Business Intelligence skills through relational database design, complex joins, Common Table Expressions (CTEs), subqueries, window functions, customer segmentation, revenue analysis, and interactive dashboard development.

**Project Type:** Business Intelligence & Data Analytics  
**Database:** MySQL  
**Dataset:** Brazilian Olist E-Commerce Public Dataset  
**Primary Language:** SQL

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify valuable customer segments using RFM analysis.
- Understand repeat purchasing behavior.
- Evaluate product category and seller performance.
- Analyze payment methods and installment patterns.
- Measure delivery performance and late-delivery rates.
- Evaluate customer satisfaction through review scores.
- Identify geographic sales trends across Brazilian states.
- Generate actionable business recommendations.

## Dataset Information

The project uses the Brazilian Olist E-Commerce Public Dataset.

| Dataset Table | Records |
|---|---:|
| customers | 99,441 |
| sellers | 3,095 |
| products | 32,951 |
| orders | 99,441 |
| order_items | 112,650 |
| order_payments | 103,886 |
| order_reviews | 99,224 |
| geolocation | 1,000,163 |
| product_category_translation | 71 |
| **Total** | **1,550,922** |

**Database Name:** `ecommerce_analytics`

The database also includes review-related backup, staging, and testing tables used during data preparation and analysis.

## Database Architecture

Designed and implemented a relational MySQL database to support structured business analysis.

- Implemented 12 database tables.
- Defined primary key constraints across all 12 tables.
- Implemented 7 foreign key constraints to establish relationships between related tables.
- Created 7 reusable SQL views for recurring business intelligence analysis.
- Organized database schema, analytical queries, and view definitions into separate SQL modules.

**Database Schema:** `sql/schema/01_database_schema.sql`

## SQL Concepts Demonstrated

- Data retrieval and filtering: SELECT, WHERE, GROUP BY, HAVING, ORDER BY.
- INNER JOIN and LEFT JOIN.
- Aggregate functions: COUNT(), SUM(), AVG(), MIN(), MAX().
- Subqueries and correlated analysis.
- Common Table Expressions (CTEs).
- Window functions: RANK(), ROW_NUMBER(), NTILE(), LAG().
- CASE statements and conditional aggregation.
- Date and time functions.
- Revenue contribution and percentage calculations.
- Customer segmentation and RFM analysis.
- Repeat purchase analysis.
- Month-over-Month sales growth.
- Data quality checks and duplicate identification.
- Reusable SQL views for business reporting.

## SQL Analysis Modules

Nine SQL analysis modules were developed to investigate different aspects of e-commerce business performance.

| SQL File | Analysis |
|---|---|
| `06_customer_rfm_segmentation.sql` | Customer RFM Segmentation |
| `07_product_category_performance.sql` | Product Category Performance |
| `08_customer_repeat_purchase_analysis.sql` | Repeat Purchase Analysis |
| `09_seller_performance_analysis.sql` | Seller Performance Analysis |
| `10_payment_analysis.sql` | Payment Analysis |
| `11_delivery_logistics_analysis.sql` | Delivery & Logistics Analysis |
| `12_customer_review_analysis.sql` | Customer Review & Satisfaction |
| `13_geographic_sales_analysis.sql` | Geographic Sales Analysis |
| `14_advanced_business_insights.sql` | Advanced Business Insights |

## Reusable SQL Views

Created seven reusable MySQL views to simplify recurring analytical queries and support dashboard integration.

1. `vw_customer_rfm_segments`
2. `vw_monthly_sales_performance`
3. `vw_category_performance`
4. `vw_seller_performance`
5. `vw_payment_performance`
6. `vw_delivery_performance`
7. `vw_customer_purchase_summary`

These views provide structured analytical outputs for customer segmentation, sales monitoring, category performance, seller evaluation, payment analysis, delivery analytics, and customer purchase behavior.

## Interactive Business Intelligence Dashboard

Developed an interactive Streamlit dashboard connected to a MySQL database to visualize e-commerce business performance.

### Dashboard Features

- **Business Overview:** Revenue, orders, delivered orders, customers, and average review score.
- **Sales Performance:** Monthly revenue trends and order analysis.
- **Product Analysis:** Top revenue-generating product categories.
- **Customer Segmentation:** RFM customer distribution and segment analysis.
- **Seller Performance:** Top sellers ranked by product revenue.
- **Payment Analysis:** Payment method distribution and transaction value.
- **Delivery Analytics:** Average delivery time and order status analysis.
- **Geographic Analysis:** Sales performance across Brazilian states.

**Technology Stack:** Python, Streamlit, MySQL, SQLAlchemy, Pandas, Plotly.

**Database Connectivity:** Direct MySQL integration using Streamlit secrets configuration.

## Key Business Findings

### 1. Overall Sales Performance

- Delivered orders: **96,478**
- Unique customers: **93,358**
- Unique products sold: **32,216**
- Delivered product revenue: **R$13.22 million**
- Freight revenue: **R$2.20 million**
- Average product revenue per delivered order: **R$137.04**

### 2. Customer Segmentation

RFM analysis identified five populated customer segments.

| Customer Segment | Customers |
|---|---:|
| Hibernating | 34,490 |
| Champions | 20,531 |
| Potential Loyalists | 19,667 |
| Loyal Customers | 15,818 |
| At Risk | 2,852 |
| **Total** | **93,358** |

The segmentation helps identify valuable customers and customers who may benefit from targeted retention campaigns.

### 3. Repeat Purchase Behavior

- One-time customers: **90,557 (97.00%)**
- Customers with multiple delivered purchases: **2,801**
- Maximum observed delivered purchases by one customer: **15**

The low repeat-purchase rate highlights opportunities to improve customer retention and loyalty.

### 4. Product Category Performance

Top revenue-generating product categories:

| Category | Product Revenue |
|---|---:|
| Health & Beauty | R$1.23 million |
| Watches & Gifts | R$1.17 million |
| Bed, Bath & Table | R$1.02 million |
| Sports & Leisure | R$954,852.55 |
| Computers & Accessories | R$888,724.61 |

Health & Beauty was the highest-performing category, contributing **9.33%** of total product revenue.

### 5. Seller Performance

- Highest-revenue seller generated **R$226,987.93** in product sales.
- The highest-order-volume seller was different from the highest-revenue seller.

This demonstrates that order volume and revenue leadership are not necessarily the same.

### 6. Payment Analysis

- Credit cards were the leading payment method.
- Credit card payments accounted for approximately **R$12.10 million**.
- Credit cards contributed **78.46%** of total payment value.
- Boleto contributed **17.96%** of total payment value.
- One-installment payments were the most frequent installment category.

### 7. Delivery & Logistics

- Delivered orders: **96,478**
- Average actual delivery time: **12.50 days**
- Average difference between estimated and actual delivery dates: **11.88 days**
- Average estimated delivery duration: **24.37 days**
- Late deliveries: **7,826**
- Late-delivery rate: **8.11%**

The analysis helps evaluate delivery efficiency and identify opportunities to improve logistics operations.

### 8. Customer Satisfaction

Review analysis was performed after identifying and handling duplicate review IDs.

| Metric | Result |
|---|---:|
| Unique reviews | 98,410 |
| Average review score | 4.09 / 5 |
| Positive reviews (4–5) | 77.14% |
| Negative reviews (1–2) | 14.63% |

The results indicate generally positive customer feedback while highlighting opportunities to improve customer experience.

### 9. Geographic Sales Analysis

- São Paulo generated approximately **R$5.07 million** in product revenue.
- São Paulo contributed **38.33%** of delivered product revenue.
- Paraíba recorded the highest average product value per delivered order at **R$217.77**.

The geographic analysis helps identify high-performing markets and regional differences in customer purchasing behavior.

### 10. Advanced Business Insights

- November 2017 recorded the highest monthly product revenue: **R$987,765.37**.
- Health & Beauty contributed **9.33%** of product revenue.
- Approximately **97%** of customers made only one delivered purchase in the observed dataset.
- Credit cards accounted for the largest share of payment value.

These findings support business decisions related to sales performance, customer retention, product strategy, and payment behavior.

## Important Analytical Notes

- Revenue refers to product sales (`order_items.price`) unless explicitly stated otherwise.
- Product revenue excludes freight charges.
- Freight revenue is analyzed separately from product revenue.
- The dataset does not provide product cost or operating expenses; therefore, profit and profit margin are not calculated.
- Repeat-purchase behavior is not equivalent to customer churn.
- Customer review analysis uses unique review IDs to avoid duplicate counting.
- The raw review table contains 99,224 rows and 98,410 unique review IDs.
- RFM recency is based on the latest delivered purchase date in the dataset.
- Early monthly growth percentages can be unusually high because of the small initial sales base.
- Results depend on the analytical filters and definitions used in each SQL query.

## Project Folder Structure

```text
Ecommerce_SQL_Analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── sql/
│   ├── schema/
│   │   └── 01_database_schema.sql
│   │
│   ├── staging/
│   │
│   ├── analysis/
│   │   ├── 06_customer_rfm_segmentation.sql
│   │   ├── 07_product_category_performance.sql
│   │   ├── 08_customer_repeat_purchase_analysis.sql
│   │   ├── 09_seller_performance_analysis.sql
│   │   ├── 10_payment_analysis.sql
│   │   ├── 11_delivery_logistics_analysis.sql
│   │   ├── 12_customer_review_analysis.sql
│   │   ├── 13_geographic_sales_analysis.sql
│   │   └── 14_advanced_business_insights.sql
│   │
│   └── views/
│       ├── 01_rfm_customer_segments.sql
│       ├── 02_monthly_sales_performance.sql
│       ├── 03_category_performance.sql
│       ├── 04_seller_performance.sql
│       ├── 05_payment_performance.sql
│       ├── 06_delivery_performance.sql
│       └── 07_customer_purchase_summary.sql
│
├── results/
│   ├── csv_exports/
│   ├── query_outputs/
│   └── README.md
│
├── docs/
│   └── business_insights.md
│
├── README.md
└── .gitignore
```

## Tools & Technologies

| Technology | Purpose |
|---|---|
| MySQL | Relational database management |
| SQL | Data analysis and business queries |
| Python | Data processing and application development |
| Streamlit | Interactive dashboard development |
| SQLAlchemy | Database connectivity |
| Pandas | Data manipulation and analysis |
| Plotly | Interactive data visualization |
| Git & GitHub | Version control and project hosting |

## Future Enhancements

- Expand interactive KPI visualizations.
- Introduce advanced customer segmentation analysis.
- Add additional business performance metrics.
- Enhance dashboard filtering and reporting capabilities.
- Improve automated reporting and analytical workflows.

## Author

**SRI DEVI BALAGAN M**

B.Tech – Artificial Intelligence & Data Science

- GitHub: [balagan1305](https://github.com/balagan1305)
- LinkedIn: [Connect on LinkedIn](https://linkedin.com/in/sri-devi-balagan-m-0662a22b4/)

---

*This project demonstrates practical SQL, MySQL, Python, and Business Intelligence skills through structured analysis of a real-world e-commerce dataset.*
