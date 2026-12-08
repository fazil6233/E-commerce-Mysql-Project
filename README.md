#**🛒 E-Commerce Database Management System**



##**📖 Overview**

 This project is a relational database for an e-commerce platform where customers place orders for products listed by sellers, and pay through multiple payment methods. It covers the full order lifecycle: from customer registration and product listing, through order placement, to payment and delivery tracking.

The database is normalized, uses primary and foreign keys to maintain data integrity, and comes pre-loaded with sample data (10 records per table) so queries can be tested right away.

##**Database Schema**

|Table	|        Description|
|---|---|
|customer|    Registered buyers (name, email, phone, address)|
|seller |      	Sellers/vendors listing products on the platform|
|product |  	Products with price, stock, and the seller who lists them|
|orders	 |     Orders placed by customers, with status and shipping address|
|order_items	|  Line items of each order (product, quantity, unit price, subtotal)|
|payment	|      Payment details per order (method, amount, status, transaction ID)|

##**Relationships**

- One customer → many orders
- One seller → many products
- One order → many order items
- One product → many order items
- One order → one or more payments

##**Key Objectives**
- Design a normalized relational schema for an e-commerce system
- Enforce data integrity using primary keys, foreign keys, NOT NULL, and UNIQUE constraints
- Track the complete order lifecycle (Pending → Shipped → Delivered / Cancelled)
- Record and monitor payments across methods (UPI, Credit Card, Debit Card, Cash) and statuses (Success, Pending, Failed)
- Manage product inventory and seller listings
- Provide sample data to practice SQL queries such as joins, aggregations, and filtering

##**🛠️ Tools & Technologies Used**
|**Category**|	  **Tool**|
|---|---|
|Database	|        MySQL|
|Language |         SQL (DDL & DML)|
|Client/IDE	  |    MySQL Workbench / MySQL CLI|
|Version Control |	Git & GitHub|









