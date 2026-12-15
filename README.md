# Business Sales Analytics Using MySQL

**Arrowstack – Database Management (SQL) Internship | Task 2**

## Project Overview

Business Sales Analytics is a SQL-based project developed using MySQL to analyze customer purchases, product performance, order trends, and sales revenue.

The project demonstrates the use of Common Table Expressions (CTEs), Window Functions, JOINs, and aggregate functions to extract meaningful business insights from relational data.

## Objectives

- Analyze monthly sales revenue.
- Identify top-selling products.
- Rank customers based on total spending.
- Calculate cumulative revenue.
- Compare monthly sales performance.
- Analyze product category performance.
- Identify repeat customers.
- Examine order status distribution.

## Technologies Used

- MySQL 8.0+
- MySQL Workbench
- SQL

## Database Structure

The project consists of four relational tables:

| Table | Description |
|---|---|
| Customers | Stores customer information |
| Products | Stores product details and categories |
| Orders | Stores order information and status |
| Order_Items | Stores products, quantities, and unit prices |

### Database Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.

## SQL Concepts Implemented

- Database and table creation
- Primary Key and Foreign Key constraints
- INNER JOIN operations
- GROUP BY and aggregate functions
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- LAG() and LEAD()
- SUM() OVER() for cumulative revenue
- Data validation queries

## Business Analytics Performed

1. **Monthly Revenue Analysis** – Calculates completed sales revenue month-wise.
2. **Revenue Comparison** – Compares current, previous, and next month revenue using LAG() and LEAD().
3. **Cumulative Revenue** – Calculates running total sales.
4. **Top-Selling Products** – Ranks products based on total revenue.
5. **Customer Analysis** – Identifies customer spending patterns.
6. **Category-wise Revenue** – Analyzes sales across product categories.
7. **Order Status Analysis** – Examines completed, pending, and cancelled orders.
8. **Repeat Customer Analysis** – Identifies customers with multiple completed orders.

## Sample Dataset

The project uses illustrative sample data:

| Table | Records |
|---|---:|
| Customers | 8 |
| Products | 6 |
| Orders | 12 |
| Order_Items | 18 |

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download or clone this repository.
3. Open `Business_Sales_Analytics.sql` in MySQL Workbench.
4. Execute the complete SQL script.
5. Explore the database and run the analytics queries.

## Project Files

- `Business_Sales_Analytics.sql` – Complete SQL implementation.
- `Business_Sales_Analytics_Documentation.docx` – Project documentation.
- `Business_Sales_Analytics_Documentation.pdf` – PDF version of documentation.

## Conclusion

This project provided hands-on experience in relational database management and business analytics using MySQL. It demonstrates how advanced SQL concepts can transform structured sales data into meaningful business insights.

**Project developed as part of the Arrowstack Database Management (SQL) Internship.**

*Note: This project uses sample data for educational and demonstration purposes.*
