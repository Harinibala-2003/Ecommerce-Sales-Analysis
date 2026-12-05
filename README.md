# E-Commerce Sales Analysis

An end-to-end E-Commerce Sales Analysis project using SQL, Python, Microsoft Excel, and Power BI to transform raw business data into meaningful insights and support data-driven decision-making.

## 1. Project Overview

The E-Commerce Sales Analysis project focuses on analyzing business performance using Power BI. It provides a consolidated view of sales, products, customers, orders, and payment performance through an interactive dashboard.

The main purpose of this project is to transform raw e-commerce data into meaningful business insights that help understand:

- Revenue performance
- Customer purchasing behaviour
- Product performance
- Order management
- Payment trends

The Power BI dashboard contains five analytical pages:

1. Overview
2. Sales Analysis
3. Products
4. Customers
5. Orders

Interactive KPIs, charts, and slicers allow users to explore business performance across different dimensions and identify important trends.

## 2. Business Problem

E-commerce businesses generate large amounts of data related to sales, customers, products, orders, and payments. However, analyzing these details separately can make it difficult to understand overall business performance.

Without a consolidated view, businesses may face challenges in:

- Tracking sales trends
- Identifying top-performing products
- Understanding customer purchasing patterns
- Monitoring order statuses
- Evaluating payment performance

This project addresses these challenges by bringing the available e-commerce data together into an interactive Power BI dashboard. It helps users monitor key business metrics and explore performance using different filters.

## 3. Project Objectives

The primary objectives of this project are:

1. **Analyze Sales Performance:** Track total sales, monthly sales trends, and average order value.
2. **Evaluate Product Performance:** Identify top-selling products and analyze sales across product categories.
3. **Understand Customer Behaviour:** Examine customer distribution, repeat purchases, and order frequency.
4. **Monitor Order Performance:** Analyze order statuses, delivered orders, and cancelled orders.
5. **Analyze Payment Performance:** Understand payment success rates and payment method distribution.
6. **Enable Interactive Analysis:** Provide slicers and visualizations to explore business performance by date, city, and category.
7. **Support Business Decisions:** Present meaningful insights that can help businesses identify improvement opportunities.

## 4. Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| SQL | Database creation, table relationships, data retrieval, and business analysis |
| Python | Data cleaning, data preparation, and exploratory data analysis |
| Pandas | Data processing and manipulation |
| NumPy | Numerical operations and data analysis |
| Microsoft Excel | Data analysis, validation, and organizing analytical results |
| Microsoft Power BI | Interactive dashboard development and business performance analysis |
| DAX | Creating calculated measures and business metrics |
| Power Query | Data preparation and transformation in Power BI |

## 5. Dataset Description

The project uses a relational dataset containing five interconnected tables. These tables capture customer information, product details, order transactions, purchased product quantities, and payment information.

### 5.1 Dataset Tables

| Table Name | Description |
|---|---|
| Customers | Stores customer ID, name, city, state, and signup date |
| Products | Contains product ID, product name, category, and price |
| Orders | Stores order ID, customer ID, order date, and order status |
| Order Details | Contains order detail ID, order ID, product ID, quantity, and unit price |
| Payments | Stores payment ID, order ID, payment method, payment status, and payment amount |

### 5.2 Dataset Size

| Table | Number of Records |
|---|---:|
| Customers | 1,000 |
| Products | 200 |
| Orders | 5,000 |
| Order Details | 8,000 |
| Payments | 5,000 |
| **Total** | **19,200** |

### 5.3 Dataset Purpose

The dataset supports analysis of:

- Overall sales and revenue performance
- Product and category-wise sales
- Customer purchasing behaviour and repeat purchases
- Order trends and order status distribution
- Payment methods and payment success rates

The relational structure allows business performance to be analyzed across multiple dimensions using SQL, Python, Excel, and Power BI.

## 6. Data Preparation and Analysis Process

The project followed a structured data analytics workflow using SQL, Python, Excel, and Power BI.

### 6.1 SQL – Database Creation and Analysis

- Created a relational database with five tables: Customers, Products, Orders, Order Details, and Payments.
- Established relationships between the tables using primary keys and foreign keys.
- Used SQL queries to retrieve, combine, and analyze business data.
- Performed business analysis using:
  - Filtering
  - Grouping
  - Joins
  - Subqueries
  - Common Table Expressions (CTEs)
  - Aggregate functions

### 6.2 Python – Data Cleaning and Analysis

- Used Python for data preparation and manipulation.
- Worked with Pandas to process and analyze the dataset.
- Performed exploratory data analysis (EDA) to understand the data and identify useful patterns.

### 6.3 Excel – Data Analysis and Validation

- Organized the analysis results into eight worksheets.
- Used Excel to review and validate the analytical results.
- Presented business-related analysis in a structured spreadsheet format.

### 6.4 Power BI – Data Modeling and Dashboard Development

- Imported the project data into Power BI.
- Established relationships between the relevant tables.
- Created DAX measures for key business metrics.
- Developed interactive KPI cards, charts, and slicers.
- Built a five-page dashboard covering Overview, Sales Analysis, Products, Customers, and Orders.

This workflow transformed the original e-commerce dataset into structured analysis and an interactive business dashboard.

## 7. Dashboard Pages Explanation

The Power BI dashboard consists of five interactive pages, each designed to analyze a specific area of the e-commerce business.

### 7.1 Overview

Provides a consolidated view of overall business performance.

**Key Performance Indicators:**
- Total Sales
- Total Orders
- Total Customers
- Delivered Percentage
- Payment Success Percentage
- Repeat Customers

**Visualizations:**
- Monthly Sales Trend
- Sales by City
- Category-wise Sales
- Top 5 Products by Sales
- Order Status Distribution
- Payment Method Distribution

### 7.2 Sales Analysis

Focuses on understanding revenue performance and sales trends.

**Key Performance Indicators:**
- Total Sales
- Average Order Value
- Sales Growth Percentage

**Visualizations:**
- Monthly Sales Performance
- Sales by City
- Category-wise Sales Performance
- Monthly Sales Growth

### 7.3 Products

Analyzes product-level and category-level sales performance.

**Key Performance Indicators:**
- Product-related sales metrics

**Visualizations:**
- Top 5 Products by Sales
- Category-wise Product Sales
- Product Price Distribution
- Products by Category

### 7.4 Customers

Focuses on customer activity and purchasing behaviour.

**Key Performance Indicators:**
- Total Customers
- Repeat Customers
- Average Orders per Customer

**Visualizations:**
- Top 10 Customers by Sales
- Customers by City
- Customer Order Frequency
- Monthly Customer Trend

### 7.5 Orders

Provides insights into order performance and transaction patterns.

**Key Performance Indicators:**
- Total Orders
- Delivered Orders
- Cancelled Orders

**Visualizations:**
- Orders by Status
- Monthly Order Trend
- Orders by City
- Orders by Payment Method

### Interactive Features

All five dashboard pages include interactive slicers for:

- Order Date
- City
- Category

These slicers allow users to explore business performance using different filters.

## 8. Overall Business View

The E-Commerce Sales Analysis dashboard provides a consolidated view of the business across five major areas: sales, products, customers, orders, and payments.

From a business perspective, the dashboard helps management understand the following:

### 8.1 Revenue Performance

Monitor overall sales revenue, average order value, monthly sales trends, and sales growth to understand business performance over time.

### 8.2 Product Performance

Identify products and categories contributing to sales and understand how product performance varies across different categories.

### 8.3 Customer Performance

Evaluate customer activity, repeat purchasing behaviour, customer distribution by city, and average orders per customer.

### 8.4 Order Management

Monitor total orders, delivered orders, cancelled orders, and monthly order patterns to understand order performance.

### 8.5 Payment Performance

Track payment success rates and payment method distribution to understand payment transaction performance.

### 8.6 Business Monitoring

Use interactive filters to examine performance by date, city, and product category. This allows management to compare different business segments and identify areas that may require further attention.

## 9. Key Business Findings

The analysis of the e-commerce dataset revealed the following key business metrics and observations.

### 9.1 Overall Sales Performance

- Total sales recorded were approximately **₹591.56 million**.
- The business recorded **5,000 orders** during the analyzed period.

### 9.2 Customer Performance

- The dataset contains **1,000 customers**.
- **957 customers** were identified as repeat customers, indicating a high level of repeat purchasing activity in the dataset.

### 9.3 Order Performance

- Approximately **61.2% of orders** were delivered.
- The dashboard provides visibility into delivered, cancelled, and other order statuses.

### 9.4 Payment Performance

- The payment success rate was approximately **78.38%**.
- Payment method distribution helps compare the usage of different payment methods.

### 9.5 Product and Sales Analysis

- Product and category-level visualizations help identify sales contributions from different products and categories.
- Monthly sales and city-wise sales visualizations provide insights into sales patterns across time and locations.

### 9.6 Summary

The findings provide an overview of revenue, customer activity, order fulfilment, and payment performance. These metrics help identify areas that may require further business investigation and improvement.

## 10. Business Recommendations

Based on the analysis and dashboard findings, the following business recommendations are proposed.

### 10.1 Improve Sales Performance

- Monitor monthly sales trends to identify periods of higher and lower sales.
- Develop targeted promotions during periods of lower sales activity.
- Track average order value to identify opportunities for increasing customer spending.

### 10.2 Strengthen Customer Retention

- Introduce loyalty programs and personalized offers to encourage repeat purchases.
- Analyze customer purchasing patterns to understand customer preferences.
- Focus on maintaining engagement with existing customers.

### 10.3 Improve Order Fulfilment

- Monitor delivered and cancelled order percentages regularly.
- Investigate the reasons behind cancelled and unsuccessful orders.
- Identify operational areas where order fulfilment can be improved.

### 10.4 Improve Payment Success

- Monitor payment success rates across different payment methods.
- Investigate failed transactions to identify possible payment-related issues.
- Provide reliable alternative payment options to customers.

### 10.5 Optimize Product Performance

- Monitor top-performing and low-performing products.
- Focus on products and categories that contribute significantly to sales.
- Review product pricing and promotional strategies based on sales performance.

### 10.6 Support Data-Driven Decisions

- Regularly monitor dashboard KPIs.
- Compare sales, customer, product, and order performance across different cities and categories.
- Use the dashboard findings to support business planning and operational decisions.

## 11. Conclusion

The E-Commerce Sales Analysis project demonstrates how data analytics tools can be used to transform raw business data into meaningful insights.

By combining SQL, Python, Excel, and Power BI, the project covers the major stages of the data analytics process, from database management and data preparation to business analysis and interactive dashboard development.

The five-page Power BI dashboard provides a consolidated view of sales, products, customers, orders, and payment performance. It enables users to explore business metrics through interactive visualizations and filters.

Overall, this project strengthened practical knowledge of data analytics, SQL querying, Python-based data analysis, Excel, Power BI, and business intelligence. It also demonstrates how data-driven insights can support better business monitoring and decision-making.

---

**Project:** E-Commerce Sales Analysis  
**Tools:** SQL | Python | Excel | Power BI | DAX | Power Query  
**Dataset:** 5 Tables | 19,200 Records  
**Dashboard:** 5 Interactive Pages
