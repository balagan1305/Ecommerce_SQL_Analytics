# E-Commerce Business Intelligence & Sales Analytics

## 1. Project Overview

This project analyzes an e-commerce marketplace dataset using MySQL to identify business performance trends, customer purchasing behaviour, product category performance, payment preferences, seller performance, and delivery efficiency.

**Database:** MySQL  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist  
**Currency:** Brazilian Real (R$)  
**Focus:** SQL-based Business Intelligence and Data Analytics

## 2. Key Business KPIs

| Metric | Result |
|---|---:|
| Total delivered orders | 96,478 |
| Unique customers | 93,358 |
| Unique products sold | 32,216 |
| Product revenue | R$13,221,498.11 |
| Freight revenue | R$2,198,275.64 |
| Average product revenue per order | R$137.04 |
| Average delivery time | 12.50 days |

## 3. Customer Behaviour Analysis

- One-Time Customers: 90,557 (97.00%)
- Repeat Customers: 2,754 (2.95%)
- Frequent Customers: 47 (0.05%)

**Business Insight:** The marketplace has a high proportion of one-time customers. Customer retention campaigns, loyalty rewards, and personalized offers could help encourage repeat purchases.

## 4. Product Category Analysis

Top revenue-generating categories:

| Category | Revenue | Contribution |
|---|---:|---:|
| Health & Beauty | R$1,233,131.72 | 9.33% |
| Watches & Gifts | R$1,166,176.98 | 8.82% |
| Bed & Bath | R$1,023,434.76 | 7.74% |
| Sports & Leisure | R$954,852.55 | 7.22% |
| Computers & Accessories | R$888,724.61 | 6.72% |

**Business Insight:** Health & Beauty leads product revenue. These categories could be prioritized for inventory planning and marketing campaigns.

## 5. Payment Analysis

| Payment Method | Payment Contribution |
|---|---:|
| Credit Card | 78.46% |
| Boleto | 17.96% |
| Voucher | 2.22% |
| Debit Card | 1.35% |

**Business Insight:** Credit cards account for the largest share of delivered-order payment value. The business should continue optimizing the credit-card checkout experience while supporting alternative payment methods.

## 6. Seller Performance

Top seller by delivered product revenue:

- Seller city: Guariba, São Paulo
- Delivered orders: 1,124
- Product revenue: R$226,987.93

**Business Insight:** Seller revenue and order volume vary considerably. Seller-level performance monitoring can help identify high-performing sellers and opportunities for operational improvement.

## 7. Delivery Performance

- Delivered orders: 96,478
- Average delivery time: 12.50 days
- Average delivery lead against estimated date: 11.88 days

**Business Insight:** On average, delivered orders arrived approximately 11.88 days before the estimated delivery date. Maintaining this performance can support customer satisfaction.

## 8. Monthly Sales Analysis

- Highest monthly product revenue: November 2017.
- Revenue in November 2017: R$987,765.37.
- Monthly revenue analysis uses SQL window functions and calendar-month comparisons.

**Business Insight:** Monthly revenue trends help identify periods of strong sales and periods that may require additional promotional activity.

## 9. Customer Segmentation (RFM)

The project includes RFM-based customer segmentation using:

- Recency: How recently a customer purchased.
- Frequency: How often a customer purchased.
- Monetary: Customer spending.

Segments include Champions, Loyal Customers, Potential Loyalists, At Risk, and Hibernating customers.

**Business Insight:** RFM segmentation can help businesses create targeted retention strategies for valuable customers and re-engagement campaigns for inactive customers.

## 10. Technical Skills Demonstrated

- MySQL database management
- Data cleaning and validation
- Complex SQL JOINs
- Common Table Expressions (CTEs)
- Subqueries
- Aggregate functions
- Window functions: LAG(), SUM() OVER()
- CASE statements
- RFM customer segmentation
- Revenue and profitability-related analysis
- Month-over-Month growth analysis
- SQL views
- Business KPI development

## 11. Business Recommendations

1. Improve customer retention through loyalty programs and personalized offers.
2. Prioritize high-revenue product categories in marketing and inventory planning.
3. Monitor seller-level revenue and order performance.
4. Maintain a smooth credit-card payment experience.
5. Monitor delivery performance and investigate late deliveries.
6. Use RFM segmentation to target valuable and inactive customer groups.

## 12. Conclusion

This project demonstrates how SQL can transform raw e-commerce data into actionable business insights. Through advanced MySQL queries, reusable views, and business-focused analysis, the project showcases practical SQL and Business Intelligence skills relevant to Data Analyst roles.