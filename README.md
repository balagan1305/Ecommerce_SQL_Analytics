# E-Commerce Business Intelligence & Sales Analytics

A MySQL-based Business Intelligence project analyzing the Brazilian Olist e-commerce dataset to uncover sales trends, customer behaviour, product performance, seller performance, payment patterns, delivery operations, customer satisfaction, and geographic sales insights.

## Project Overview

This project uses SQL to transform raw e-commerce data into meaningful business insights.

It demonstrates practical SQL and Business Intelligence skills through data analysis, complex joins, Common Table Expressions (CTEs), subqueries, window functions, customer segmentation, and revenue analysis.

**Project Type:** Business Intelligence & Data Analytics
**Database:** MySQL
**Dataset:** Brazilian Olist E-Commerce Dataset
**Primary Language:** SQL

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify valuable customer segments using RFM analysis.
- Understand repeat purchasing behaviour.
- Evaluate product category and seller performance.
- Analyze payment methods and installment patterns.
- Measure delivery performance and late-delivery rates.
- Evaluate customer satisfaction through review scores.
- Identify geographic sales trends.
- Generate actionable business recommendations.

## Dataset Information

The project uses the Brazilian Olist E-Commerce Public Dataset.

| Table | Records |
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

**Database name:** `ecommerce_analytics`

## Database Architecture

The project uses a relational MySQL database named
`ecommerce_analytics`.

- Implemented 12 database tables, including review-related
  backup, staging, and testing tables.
- Defined primary key constraints for the database tables.
- Implemented 7 foreign key constraints to establish
  relationships between related tables.
- Created 7 reusable SQL views for business intelligence analysis.
- Maintained the complete database schema in
  `sql/schema/01_database_schema.sql`.

The database schema includes table definitions, constraints,
and analytical view definitions.

## SQL Concepts Demonstrated

- SELECT, WHERE, GROUP BY, HAVING, ORDER BY
- INNER JOIN and LEFT JOIN
- Aggregate functions
- Subqueries
- Common Table Expressions (CTEs)
- Window functions: RANK(), ROW_NUMBER(), NTILE(), LAG()
- CASE statements
- Date and time functions
- Revenue contribution and percentage calculations
- Customer segmentation and RFM analysis
- Repeat purchase analysis
- Month-over-Month sales growth
- SQL views for reusable business reporting

## Analysis Modules

| SQL File | Analysis |
|---|---|
| `06_customer_rfm_segmentation.sql` | Customer RFM Segmentation |
| `07_product_category_performance.sql` | Product Category Performance |
| `08_customer_repeat_purchase_analysis.sql` | Customer Repeat Purchase Analysis |
| `09_seller_performance_analysis.sql` | Seller Performance Analysis |
| `10_payment_analysis.sql` | Payment Analysis |
| `11_delivery_logistics_analysis.sql` | Delivery & Logistics Analysis |
| `12_customer_review_analysis.sql` | Customer Review & Satisfaction |
| `13_geographic_sales_analysis.sql` | Geographic Sales Analysis |
| `14_advanced_business_insights.sql` | Advanced Business Insights |

### SQL Views

Seven reusable SQL views were created:

- `vw_customer_rfm_segments`
- `vw_monthly_sales_performance`
- `vw_category_performance`
- `vw_seller_performance`
- `vw_payment_performance`
- `vw_delivery_performance`
- `vw_customer_purchase_summary`

These views provide structured outputs for recurring business analysis.

## Interactive Business Intelligence Dashboard

Developed an interactive Streamlit dashboard connected to a MySQL database to visualize e-commerce business performance.

### Dashboard Features

- **Business Overview:** Revenue, orders, delivered orders, customers, and average review score.
- **Sales Performance:** Monthly revenue trends and order analysis.
- **Product Analysis:** Top 15 revenue-generating product categories.
- **Customer Segmentation:** RFM customer distribution and segment analysis.
- **Seller Performance:** Top 10 sellers ranked by revenue.
- **Payment Analysis:** Payment method distribution and transaction value.
- **Delivery Analytics:** Average delivery time and order status distribution.
- **Geographic Analysis:** Sales performance across Brazilian states.

**Technology Stack:** Python, Streamlit, MySQL, SQLAlchemy, Pandas, Plotly.

**Database Connectivity:** Direct MySQL integration using secure Streamlit secrets configuration.


## Key Business Findings

### 1. Overall Sales Performance

- Delivered orders: **96,478**
- Unique customers: **93,358**
- Unique products sold: **32,216**
- Delivered product revenue: **R$13.22 million**
- Freight revenue: **R$2.20 million**
- Average product revenue per delivered order: **R$137.04**

### 2. Customer Segmentation

RFM analysis identified five customer segments:

| Customer Segment | Customers |
|---|---:|
| Hibernating | 34,490 |
| Champions | 20,531 |
| Potential Loyalists | 19,667 |
| Loyal Customers | 15,818 |
| At Risk | 2,852 |

The analysis helps identify valuable customers and customers who may need retention campaigns.

### 3. Repeat Purchase Behaviour

- One-time customers: **90,557 (97.00%)**
- Customers with multiple delivered purchases: **2,801**
- Maximum observed delivered purchases by one customer: **15**

The low repeat-purchase rate highlights an opportunity to improve customer retention and loyalty.

### 4. Product Category Performance

Top revenue-generating categories:

| Category | Product Revenue |
|---|---:|
| Health & Beauty | R$1.23 million |
| Watches & Gifts | R$1.17 million |
| Bed, Bath & Table | R$1.02 million |
| Sports & Leisure | R$954,852.55 |
| Computers & Accessories | R$888,724.61 |

Health & Beauty contributed the highest share of product revenue at **9.33%**.

### 5. Seller Performance

- The highest-revenue seller generated **R$226,987.93** in product sales.
- The seller with the highest order volume was different from the highest-revenue seller.

This demonstrates that order volume and revenue leadership are not necessarily the same.

### 6. Payment Analysis

- Credit cards were the most commonly used payment method.
- Credit card payments accounted for approximately **R$12.10 million** in the payment performance view.
- One-installment payments were the most frequent installment category.

### 7. Delivery & Logistics

- Delivered orders: **96,478**
- Average delivery time: **12.50 days**
- Average estimated delivery time: **24.37 days**
- Late deliveries: **7,826**
- Late-delivery rate: **8.11%**

The analysis helps evaluate delivery efficiency and identify opportunities to improve logistics.

### 8. Customer Satisfaction

- Unique reviews after deduplication: **98,410**
- Average review score: **4.09 out of 5**
- Positive reviews (4–5): **77.14%**
- Negative reviews (1–2): **14.62%**

### 9. Geographic Sales

- São Paulo generated approximately **R$5.07 million** in product revenue.
- São Paulo contributed **38.33%** of delivered product revenue.
- Paraíba recorded the highest average product value per delivered order at **R$217.77**.

### 10. Advanced Business Insights

- November 2017 recorded the highest monthly product revenue: **R$987,765.37**.
- Health & Beauty contributed **9.33%** of product revenue.
- Approximately **97%** of customers made only one delivered purchase in the observed dataset.

## Important Analytical Notes

- Revenue refers to product sales (`order_items.price`) unless explicitly stated otherwise.
- Product revenue excludes freight charges.
- The dataset does not provide product cost or operating expenses; therefore, profit and profit margin are not calculated.
- Repeat-purchase behaviour is not equivalent to customer churn.
- Duplicate review IDs were handled during review analysis.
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
│       └── other SQL view scripts
│
├── results/
│   ├── csv_exports/
│   ├── query_outputs/
│   └── README.md
│
├── powerbi/
│
├── docs/
│   └── business_insights.md
│
├── README.md
└── .gitignore
```

## Tools & Technologies

- MySQL
- SQL
- MySQL Workbench
- Visual Studio Code
- Git
- GitHub

## Future Enhancements

- Expand interactive KPI visualizations.
- Introduce advanced customer segmentation analysis.
- Add additional business performance metrics.
- Enhance dashboard filtering and reporting capabilities.

## Author

**SRI DEVI BALAGAN M**
B.Tech Artificial Intelligence & Data Science

- GitHub: [balagan1305](https://github.com/balagan1305)
- LinkedIn: [SRI – LinkedIn](https://linkedin.com/in/sri-devi-balagan-m-0662a22b4/)

---

*This project demonstrates practical MySQL, SQL analytics, and Business Intelligence skills through analysis of a real-world e-commerce dataset.*
