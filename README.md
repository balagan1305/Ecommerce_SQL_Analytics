# E-Commerce Business Intelligence & Sales Analytics

A SQL-based Business Intelligence project using MySQL to analyze e-commerce sales, customer purchasing behaviour, product performance, seller performance, payments, delivery operations, customer satisfaction, and geographic revenue.

## Project Overview

This project analyzes the Brazilian Olist e-commerce dataset to identify business trends and generate actionable insights using SQL.

The goal is to demonstrate practical SQL and Business Intelligence skills, including data analysis, complex joins, Common Table Expressions (CTEs), subqueries, window functions, customer segmentation, and revenue analysis.

**Project Type:** Business Intelligence & Data Analytics  
**Database:** MySQL  
**Dataset:** Brazilian Olist E-Commerce Dataset  
**Primary Language:** SQL

## Business Objectives

- Analyze overall sales and revenue performance.
- Identify high-value customer segments using RFM analysis.
- Understand repeat purchasing behaviour.
- Evaluate product category and seller performance.
- Analyze payment methods and installment patterns.
- Measure delivery performance and late-delivery rates.
- Evaluate customer satisfaction through review scores.
- Identify geographic sales trends.
- Generate business insights to support decision-making.

## Dataset Information

The project uses the Brazilian Olist e-commerce dataset.

The database contains the following tables:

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

**Total records: 1,560,922**

## Database Structure

Database name: `ecommerce_analytics`

Main tables:
- customers
- sellers
- products
- orders
- order_items
- order_payments
- order_reviews
- geolocation
- product_category_translation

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
- Customer segmentation
- RFM analysis
- Repeat purchase analysis
- Month-over-Month sales growth

## Analysis Modules

| SQL File | Analysis |
|---|---|
| 06_customer_rfm_segmentation.sql | Customer RFM Segmentation |
| 07_product_category_performance.sql | Product Category Performance |
| 08_customer_repeat_purchase_analysis.sql | Customer Repeat Purchase Analysis |
| 09_seller_performance_analysis.sql | Seller Performance Analysis |
| 10_payment_analysis.sql | Payment Analysis |
| 11_delivery_logistics_analysis.sql | Delivery & Logistics Analysis |
| 12_customer_review_analysis.sql | Customer Review & Satisfaction |
| 13_geographic_sales_analysis.sql | Geographic Sales Analysis |
| 14_advanced_business_insights.sql | Advanced Business Insights |

Additional SQL files:
- `sql/schema/01_create_tables.sql` — Database table creation.
- `sql/views/01_rfm_customer_segments.sql` — Customer RFM segmentation view.

## Key Business Findings

### 1. Overall Sales Performance
- Delivered orders: 96,478
- Unique customers: 93,358
- Unique products sold: 32,216
- Delivered product revenue: R$13.22 million
- Freight revenue: R$2.20 million
- Average product value per delivered order: R$137.04

### 2. Customer Segmentation
RFM analysis identified five customer segments:
- Hibernating: 34,490
- Champions: 20,531
- Potential Loyalists: 19,667
- Loyal Customers: 15,818
- At Risk: 2,852

### 3. Repeat Purchase Behaviour
- One-time customers: 90,557 (97.00%)
- Repeat customers: 2,801 in the dedicated repeat-purchase analysis.
- Maximum observed delivered purchases by one customer: 15.

The low repeat-purchase rate highlights an opportunity to improve customer retention.

### 4. Product Category Performance
Top revenue-generating categories:
1. Health & Beauty — R$1.23 million
2. Watches & Gifts — R$1.17 million
3. Bed, Bath & Table — R$1.02 million
4. Sports & Leisure — R$954,852.55
5. Computers & Accessories — R$888,724.61

### 5. Seller Performance
The highest-revenue seller generated R$226,987.93 in product sales.

The seller with the highest order volume was different, demonstrating that sales volume and revenue leadership are not necessarily the same.

### 6. Payment Analysis
- Credit cards contributed approximately R$12.54 million in payment value.
- Credit card payments were the most common payment method.
- One-installment payments were the most frequent installment category.

### 7. Delivery & Logistics
- Average delivery time: 12.50 days.
- Average estimated delivery time: 24.37 days.
- Late deliveries: 7,826.
- Late-delivery rate: 8.11%.

### 8. Customer Satisfaction
- Unique reviews after deduplication: 98,410.
- Average review score: 4.09 out of 5.
- Positive reviews (4–5): 77.14%.
- Negative reviews (1–2): 14.62%.

### 9. Geographic Sales
- São Paulo generated R$5.07 million in product revenue.
- São Paulo contributed 38.33% of delivered product revenue.
- Paraíba recorded the highest average product value per delivered order at R$217.77.

### 10. Advanced Business Insights
- November 2017 recorded the highest monthly product revenue: R$987,765.37.
- Health & Beauty contributed 9.33% of product revenue.
- 97% of customers made only one delivered purchase in the observed dataset.

## Important Analytical Notes

- Revenue refers to product sales (`order_items.price`) unless explicitly stated otherwise.
- Product revenue excludes freight charges.
- The dataset does not provide product cost or operating expenses; therefore, profit is not calculated.
- Repeat-purchase behaviour is not equivalent to customer churn.
- Duplicate review IDs were handled during review analysis.
- RFM recency is based on the latest delivered purchase date in the dataset.
- Early monthly growth percentages can be unusually high because of the small initial sales base.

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
│   │   └── 01_create_tables.sql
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
│       └── 01_rfm_customer_segments.sql
│
├── results/
│   ├── csv_exports/
│   ├── query_outputs/
│   └── README.md
│
├── powerbi/
├── docs/
├── README.md
└── .gitignore
```

## Tools & Technologies

- MySQL
- SQL
- MySQL Workbench
- VS Code / Text Editor
- Git & GitHub

## Future Enhancements

- Build an interactive Power BI dashboard.
- Develop sales, customer, product, and logistics dashboards.
- Add visual KPI reporting.
- Present business recommendations through an executive dashboard.

## Author

**SRI**

B.Tech Artificial Intelligence & Data Science

GitHub: [balagan1305](https://github.com/balagan1305)

LinkedIn: [SRI – LinkedIn](https://linkedin.com/in/sri-devi-balagan-m-0662a22b4/)

---

*This project was developed to demonstrate practical MySQL, SQL analytics, and Business Intelligence skills through a real-world e-commerce dataset.*