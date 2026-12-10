# E-Commerce Database Management System



##  Overview

 This project is a relational database for an e-commerce platform where customers place orders for products listed by sellers, and pay through multiple payment methods. It covers the full order lifecycle: from customer registration and product listing, through order placement, to payment and delivery tracking.

The database is normalized, uses primary and foreign keys to maintain data integrity, and comes pre-loaded with sample data (10 records per table) so queries can be tested right away.

## Database Schema

|Table	|        Description|
|---|---|
|customer|    Registered buyers (name, email, phone, address)|
|seller |      	Sellers/vendors listing products on the platform|
|product |  	Products with price, stock, and the seller who lists them|
|orders	 |     Orders placed by customers, with status and shipping address|
|order_items	|  Line items of each order (product, quantity, unit price, subtotal)|
|payment	|      Payment details per order (method, amount, status, transaction ID)|

## Relationships

- One customer → many orders
- One seller → many products
- One order → many order items
- One product → many order items
- One order → one or more payments

## Key Objectives

- Design a normalized relational schema for an e-commerce system
- Enforce data integrity using primary keys, foreign keys, NOT NULL, and UNIQUE constraints
- Track the complete order lifecycle (Pending → Shipped → Delivered / Cancelled)
- Record and monitor payments across methods (UPI, Credit Card, Debit Card, Cash) and statuses (Success, Pending, Failed)
- Manage product inventory and seller listings
- Provide sample data to practice SQL queries such as joins, aggregations, and filtering

## Tools & Technologies Used

|**Category**|	  **Tool**|
|---|---|
|Database	|        MySQL|
|Language |         SQL (DDL & DML)|
|Client/IDE	  |    MySQL Workbench / MySQL CLI|
|Version Control |	Git & GitHub|

## Database Design

**1. Customer Table**   
|Column	|Type	|Description|
|---|---|---|
|customer_id	|INT|	Primary Key – Unique customer identifier|
|customer_name|	VARCHAR(100)|	Customer's full name (NOT NULL)|
|email	|VARCHAR(100)|	Customer's email address (UNIQUE)|
|phone|	VARCHAR(15)|	Customer's contact number|
|address|	VARCHAR(255)	|Customer's address|
|created_at	|TIMESTAMP|	Account creation time (default: current timestamp)|

##**2. Seller Table**    
|Column|	Type|	Description|
|---|---|---|
|seller_id|	INT	|Primary Key – Unique seller identifier|
|seller_name|	VARCHAR(100)|	Seller or business name (NOT NULL)|
|email|	VARCHAR(100)|	Seller's email address (UNIQUE)|
|phone|	VARCHAR(15)	|Seller's contact number|
|business_address|	VARCHAR(255)|	Seller's business location|
|created_at	|TIMESTAMP	|Seller registration time (default: current timestamp)|

##**3. Orders Table**   
|Column|	Type|	Description|
|---|---|---|
|order_id	|INT|	Primary Key – Unique order identifier|
|customer_id	|INT|	Foreign Key – References customer(customer_id)|
|order_date|	DATETIME	|Date and time the order was placed (default: current timestamp)|
|total_amount|	DECIMAL(10,2)	|Total order amount (NOT NULL)|
|order_status|	VARCHAR(30)|	Order status – Pending, Shipped, Delivered, Cancelled (default: Pending)|
|shipping_address|	VARCHAR(255)|	Delivery address for the order|

##**4. Product Table**   
|Column	|Type|	Description|
|---|---|---|
|product_id|	INT|	Primary Key – Unique product identifier|
|seller_id|	INT	|Foreign Key – References seller(seller_id)|
|product_name	|VARCHAR(150)|	Name of the product (NOT NULL)|
|description	|TEXT	|Detailed product description|
|price	DECIMAL|(10,2)|	Price per unit (NOT NULL)|
|stock_quantity|	INT	|Available stock (default: 0)|
created_at|	TIMESTAMP|	Product listing time (default: current timestamp)|

##**5. Order_Items Table**    
|Column	|Type|	Description|
|---|---|---|
|order_item_id|	INT|	Primary Key – Unique order item identifier|
|order_id	|INT	|Foreign Key – References orders(order_id)|
|product_id|	INT|	Foreign Key – References product(product_id)|
|quantity	|INT	|Number of units ordered (NOT NULL)|
|unit_price|	DECIMAL(10,2)	|Price per unit at the time of order (NOT NULL)|
|subtotal	|DECIMAL(10,2)	|quantity × unit_price (NOT NULL)|

##**6. Payment Table**   
|Column|	Type|	Description|
|---|---|---|
|payment_id|	INT|	Primary Key – Unique payment identifier|
|order_id	|INT	|Foreign Key – References orders(order_id)|
|payment_date|	DATETIME	|Date and time of payment (default: current timestamp)|
|payment_method	|VARCHAR(50)	|Method used – UPI, Credit Card, Debit Card, Cash|
|amount	|DECIMAL(10,2)|	Amount paid (NOT NULL)|
|payment_status	|VARCHAR(30)	|Payment status – Success, Pending, Failed (default: Pending)|
|transaction_id	|VARCHAR(100)|	Unique transaction reference (UNIQUE)|

## SQL QUERIES AND OUTPUT

### Q1.  Display the total number of customers registered on each date.

Query:
SELECT DATE(created_at) AS registration_date, COUNT(customer_id) AS total_customers FROM customer GROUP BY DATE(created_at);

<img src="images/q1.png" alt="Q1" width="250" height='400'/> &nbsp;

---

### Q2.  Find the total number of products listed by each seller.

Query:
SELECT s.seller_id,s.seller_name,COUNT(p.product_id) AS total_products FROM seller s LEFT JOIN product p ON s.seller_id = p.seller_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q2.png" alt="Q2" width="250" height='400'/> &nbsp;

---














