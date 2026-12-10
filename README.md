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

## **1. Customer Table**   
|Column	|Type	|Description|
|---|---|---|
|customer_id	|INT|	Primary Key – Unique customer identifier|
|customer_name|	VARCHAR(100)|	Customer's full name (NOT NULL)|
|email	|VARCHAR(100)|	Customer's email address (UNIQUE)|
|phone|	VARCHAR(15)|	Customer's contact number|
|address|	VARCHAR(255)	|Customer's address|
|created_at	|TIMESTAMP|	Account creation time (default: current timestamp)|

## **2. Seller Table**    
|Column|	Type|	Description|
|---|---|---|
|seller_id|	INT	|Primary Key – Unique seller identifier|
|seller_name|	VARCHAR(100)|	Seller or business name (NOT NULL)|
|email|	VARCHAR(100)|	Seller's email address (UNIQUE)|
|phone|	VARCHAR(15)	|Seller's contact number|
|business_address|	VARCHAR(255)|	Seller's business location|
|created_at	|TIMESTAMP	|Seller registration time (default: current timestamp)|

## **3. Orders Table**   
|Column|	Type|	Description|
|---|---|---|
|order_id	|INT|	Primary Key – Unique order identifier|
|customer_id	|INT|	Foreign Key – References customer(customer_id)|
|order_date|	DATETIME	|Date and time the order was placed (default: current timestamp)|
|total_amount|	DECIMAL(10,2)	|Total order amount (NOT NULL)|
|order_status|	VARCHAR(30)|	Order status – Pending, Shipped, Delivered, Cancelled (default: Pending)|
|shipping_address|	VARCHAR(255)|	Delivery address for the order|

## **4. Product Table**   
|Column	|Type|	Description|
|---|---|---|
|product_id|	INT|	Primary Key – Unique product identifier|
|seller_id|	INT	|Foreign Key – References seller(seller_id)|
|product_name	|VARCHAR(150)|	Name of the product (NOT NULL)|
|description	|TEXT	|Detailed product description|
|price	DECIMAL|(10,2)|	Price per unit (NOT NULL)|
|stock_quantity|	INT	|Available stock (default: 0)|
created_at|	TIMESTAMP|	Product listing time (default: current timestamp)|

## **5. Order_Items Table**    
|Column	|Type|	Description|
|---|---|---|
|order_item_id|	INT|	Primary Key – Unique order item identifier|
|order_id	|INT	|Foreign Key – References orders(order_id)|
|product_id|	INT|	Foreign Key – References product(product_id)|
|quantity	|INT	|Number of units ordered (NOT NULL)|
|unit_price|	DECIMAL(10,2)	|Price per unit at the time of order (NOT NULL)|
|subtotal	|DECIMAL(10,2)	|quantity × unit_price (NOT NULL)|

## **6. Payment Table**   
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

### Q3.  Display the average price of products for each seller.

Query:
SELECT s.seller_id, s.seller_name, ROUND(AVG(p.price), 2) AS avg_price FROM seller s JOIN product p ON s.seller_id = p.seller_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q3.png" alt="Q3" width="250" height='400'/> &nbsp;

---

### Q4.  Find the total number of orders placed by each customer.

Query:
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name;

<img src="images/q4.png" alt="Q4" width="250" height='400'/> &nbsp;

---

### Q5.   Display the total sales revenue generated by each seller.

Query:
SELECT s.seller_id, s.seller_name, SUM(oi.subtotal) AS total_revenue FROM seller s JOIN product p ON s.seller_id = p.seller_id JOIN order_items oi ON p.product_id = oi.product_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q5.png" alt="Q5" width="250" height='400'/> &nbsp;

---

### Q6.   Find the total quantity sold for each product.

Query:
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS total_quantity_sold FROM product p JOIN order_items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name;

<img src="images/q6.png" alt="Q6" width="250" height='400'/> &nbsp;

---

### Q7.   Display the total payment amount received through each payment method.

Query:
SELECT payment_method, SUM(amount) AS total_amount FROM payment GROUP BY payment_method;

<img src="images/q7.png" alt="Q7" width="250" height='400'/> &nbsp;

---

### Q8.   Find the number of orders placed on each order date.

Query:
SELECT DATE(order_date) AS order_day, COUNT(order_id) AS total_orders FROM orders GROUP BY DATE(order_date);

<img src="images/q8.png" alt="Q8" width="250" height='400'/> &nbsp;

---

### Q9.    Display the total order amount for each customer

Query:
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_order_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name;

<img src="images/q9.png" alt="Q9" width="250" height='400'/> &nbsp;

---

### Q10.    Find the number of payments under each payment status.

Query:
SELECT payment_status, COUNT(payment_id) AS total_payments FROM payment GROUP BY payment_status;

<img src="images/q10.png" alt="Q10" width="250" height='400'/> &nbsp;

---

### Q11.   Display customer names along with their order IDs.

Query:
SELECT c.customer_name, o.order_id FROM customer c JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q11.png" alt="Q11" width="250" height='400'/> &nbsp;

---

### Q12.    Display customer names, order IDs, order dates, and order amounts.

Query:
SELECT c.customer_name, o.order_id, o.order_date, o.total_amount AS order_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q12.png" alt="Q12" width="250" height='400'/> &nbsp;

---

### Q13.     Display product names along with their seller names

Query:
SELECT p.product_name, s.seller_name FROM product p JOIN seller s ON p.seller_id = s.seller_id;

<img src="images/q13.png" alt="Q13" width="250" height='400'/> &nbsp;

---

### Q14.     Display order IDs, customer names, and payment amounts

Query:
SELECT o.order_id, c.customer_name, pay.amount AS payment_amount FROM orders o JOIN customer c ON o.customer_id = c.customer_id JOIN payment pay ON o.order_id = pay.order_id;

<img src="images/q14.png" alt="Q14" width="250" height='400'/> &nbsp;

---

### Q15.       Display product names, quantities, unit prices, and subtotals from ORDER_ITEMS.

Query:
SELECT p.product_name, oi.quantity, oi.unit_price, oi.subtotal FROM order_items oi JOIN product p ON oi.product_id = p.product_id;

<img src="images/q15.png" alt="Q15" width="250" height='400'/> &nbsp;

---

### Q16.        Display customer names, product names, and quantities of products they purchased.

Query:
SELECT c.customer_name, p.product_name, oi.quantity FROM customer c JOIN orders o ON c.customer_id = o.customer_id JOIN order_items oi ON o.order_id = oi.order_id JOIN product p ON oi.product_id = p.product_id;

<img src="images/q16.png" alt="Q16" width="250" height='400'/> &nbsp;

---

### Q17.       Display seller names along with the products they sell.

Query:
SELECT s.seller_name, p.product_name FROM seller s JOIN product p ON s.seller_id = p.seller_id;

<img src="images/q17.png" alt="Q17" width="250" height='400'/> &nbsp;

---

### Q18.       Display customer names, order IDs, product names, and payment statuses.

Query:
SELECT c.customer_name, o.order_id, p.product_name, pay.payment_status FROM customer c JOIN orders o ON c.customer_id = o.customer_id JOIN order_items oi ON o.order_id = oi.order_id JOIN product p ON oi.product_id = p.product_id JOIN payment pay ON o.order_id = pay.order_id;

<img src="images/q18.png" alt="Q18" width="250" height='400'/> &nbsp;

---

### Q19.       Display all customers along with their orders, including customers who have not placed any orders

Query:
SELECT c.customer_id, c.customer_name, o.order_id, o.order_date, o.total_amount FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q19.png" alt="Q19" width="250" height='400'/> &nbsp;

---

### Q20.        Display seller names, product names, order IDs, and quantities sold

Query:
SELECT s.seller_name, p.product_name, oi.order_id, oi.quantity FROM seller s JOIN product p ON s.seller_id = p.seller_id JOIN order_items oi ON p.product_id = oi.product_id;

<img src="images/q20.png" alt="Q20" width="250" height='400'/> &nbsp;

---

### Q21.         Find products whose price is greater than the average price of all products.

Query:
SELECT product_id, product_name, price FROM product WHERE price > (SELECT AVG(price) FROM product);

<img src="images/q21.png" alt="Q21" width="250" height='400'/> &nbsp;

---

### Q22.          Find customers who have placed at least one order.

Query:
SELECT customer_id, customer_name FROM customer WHERE customer_id IN (SELECT customer_id FROM orders);

<img src="images/q22.png" alt="Q22" width="250" height='400'/> &nbsp;

---

### Q23.         Find products whose price is greater than the price of every product supplied by a specified seller.

Query:
SELECT product_id, product_name, price, seller_id FROM product WHERE price > ALL (SELECT price FROM product WHERE seller_id = 1);

<img src="images/q23.png" alt="Q23" width="250" height='400'/> &nbsp;

---

### Q24.        Display customers who have placed more orders than the average number of orders per customer.

Query:
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name HAVING COUNT(o.order_id) > (SELECT AVG(order_count) FROM (SELECT COUNT(order_id) AS order_count FROM orders GROUP BY customer_id) AS t);

<img src="images/q24.png" alt="Q24" width="250" height='400'/> &nbsp;

---

### Q25.        Find sellers who sell at least one product priced higher than the overall average product price

Query:
SELECT seller_id, seller_name FROM seller WHERE seller_id IN (SELECT seller_id FROM product WHERE price > (SELECT AVG(price) FROM product));

<img src="images/q25.png" alt="Q25" width="250" height='400'/> &nbsp;

---

### Q26.        Find the customer who placed the highest-value order.

Query:
SELECT c.customer_id, c.customer_name, o.order_id, o.total_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id WHERE o.total_amount = (SELECT MAX(total_amount) FROM orders);

<img src="images/q26.png" alt="Q26" width="250" height='400'/> &nbsp;

---

### Q27.         Display products that have never been ordered

Query:
SELECT p.product_id, p.product_name FROM product p WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id);

<img src="images/q27.png" alt="Q27" width="250" height='400'/> &nbsp;

---

### Q28.         Find orders whose total amount is greater than the average order amount.

Query:
SELECT order_id, customer_id, total_amount FROM orders WHERE total_amount > (SELECT AVG(total_amount) FROM orders);

<img src="images/q28.png" alt="Q28" width="250" height='400'/> &nbsp;

---

### Q29.        Find customers whose total order spending is greater than the average total spending per customer.

Query:
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_spent FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name HAVING SUM(o.total_amount) > (SELECT AVG(customer_total) FROM (SELECT SUM(total_amount) AS customer_total FROM orders GROUP BY customer_id) AS t);

<img src="images/q29.png" alt="Q29" width="250" height='400'/> &nbsp;

---

### Q30.        Find the second-highest-priced product using a subquery.

Query:
SELECT product_id, product_name, price FROM product WHERE price = (SELECT MAX(price) FROM product WHERE price < (SELECT MAX(price) FROM product));

<img src="images/q30.png" alt="Q30" width="250" height='400'/> &nbsp;

---

## Advantages

- Data integrity: Primary keys, foreign keys, and UNIQUE / NOT NULL constraints prevent duplicate, orphaned, or invalid records.
- Organized structure: Separate tables for customers, sellers, products, orders, order items, and payments reduce data redundancy.
- Complete order tracking: Order status and payment status can be monitored from placement to delivery.
- Multiple payment methods: Supports UPI, credit card, debit card, and cash payments.
- Seller and inventory management: Each product is linked to a seller and has stock tracking.
- Easy to query: Well-defined relationships make joins, reports, and analytics simple.
- Ready-to-use sample data: Pre-loaded records let you test queries immediately.

---

## Limitations

- Addresses are stored as plain text, with no separate address table for multiple addresses per customer.
- No authentication layer: there are no user login, password, or role management tables.
- No product categories, reviews, ratings, or discount/coupon support.
- Order status and payment status are stored as plain VARCHAR values, so invalid values are not blocked at the database level.
- No indexes beyond keys, so performance on very large datasets may suffer.
- No triggers or stored procedures, so stock updates and order totals must be handled manually.
- Customer and seller IDs are entered manually instead of using AUTO_INCREMENT.
- No support for product variants such as size or color.

---

## Future Scope

- Add product categories, reviews, and ratings tables.
- Add a cart and wishlist module.
- Support discounts, coupons, and offers.
- Add multiple shipping addresses per customer and a delivery/shipment tracking table.
- Use AUTO_INCREMENT IDs and ENUM or check constraints for statuses.
- Implement triggers to automatically reduce stock and calculate order totals.
- Create stored procedures and views for common reports such as monthly sales and top products.
- Add indexes to improve query performance at scale.
- Build a front-end or backend application (e.g. Java, Python, or Node.js) on top of the database.
- Add secure user authentication and role-based access.

---

## Conclusion

The E-Commerce Database Management System provides a solid, well-structured foundation for managing customers, sellers, products, orders, and payments in an online marketplace. By using proper relationships and constraints, it keeps data consistent while supporting the full order and payment lifecycle. Although it is intentionally simple, it can be extended with features such as categories, reviews, coupons, and automation through triggers, making it a strong base for both learning SQL and building a complete e-commerce application.











