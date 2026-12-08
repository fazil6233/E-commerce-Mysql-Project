CREATE DATABASE ecommerce;
USE ecommerce;

DROP TABLE IF EXISTS payment;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS seller;
DROP TABLE IF EXISTS customer;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE seller (
    seller_id INT PRIMARY KEY,
    seller_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    business_address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending',
    shipping_address VARCHAR(255),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    seller_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (seller_id) REFERENCES seller(seller_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30) DEFAULT 'Pending',
    transaction_id VARCHAR(100) UNIQUE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO customer VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Pune', DEFAULT),
(2, 'Amit Patil', 'amit@gmail.com', '9876543211', 'Mumbai', DEFAULT),
(3, 'Priya Singh', 'priya@gmail.com', '9876543212', 'Delhi', DEFAULT),
(4, 'Sneha Kulkarni', 'sneha@gmail.com', '9876543213', 'Nashik', DEFAULT),
(5, 'Rohit Verma', 'rohit@gmail.com', '9876543214', 'Bangalore', DEFAULT),
(6, 'Neha Joshi', 'neha@gmail.com', '9876543215', 'Hyderabad', DEFAULT),
(7, 'Karan Mehta', 'karan@gmail.com', '9876543216', 'Chennai', DEFAULT),
(8, 'Pooja Desai', 'pooja@gmail.com', '9876543217', 'Pune', DEFAULT),
(9, 'Vikas Yadav', 'vikas@gmail.com', '9876543218', 'Jaipur', DEFAULT),
(10, 'Anjali More', 'anjali@gmail.com', '9876543219', 'Nagpur', DEFAULT);

INSERT INTO seller VALUES
(1, 'Tech World', 'tech@gmail.com', '9000000001', 'Pune', DEFAULT),
(2, 'Fashion Hub', 'fashion@gmail.com', '9000000002', 'Mumbai', DEFAULT),
(3, 'Home Decor', 'home@gmail.com', '9000000003', 'Delhi', DEFAULT),
(4, 'Mobile Store', 'mobile@gmail.com', '9000000004', 'Nashik', DEFAULT),
(5, 'Sports Zone', 'sports@gmail.com', '9000000005', 'Bangalore', DEFAULT),
(6, 'Book Center', 'books@gmail.com', '9000000006', 'Hyderabad', DEFAULT),
(7, 'Kitchen World', 'kitchen@gmail.com', '9000000007', 'Chennai', DEFAULT),
(8, 'Shoe Palace', 'shoes@gmail.com', '9000000008', 'Pune', DEFAULT),
(9, 'Beauty Store', 'beauty@gmail.com', '9000000009', 'Jaipur', DEFAULT),
(10, 'Gaming Store', 'gaming@gmail.com', '9000000010', 'Nagpur', DEFAULT);

INSERT INTO orders VALUES
(1001, 1, '2026-11-01 10:30:00', 55000, 'Delivered', 'Pune'),
(1002, 2, '2026-11-02 11:00:00', 1600, 'Delivered', 'Mumbai'),
(1003, 3, '2026-11-03 12:15:00', 25000, 'Shipped', 'Delhi'),
(1004, 4, '2026-11-04 13:20:00', 20000, 'Pending', 'Nashik'),
(1005, 5, '2026-11-05 14:00:00', 2400, 'Delivered', 'Bangalore'),
(1006, 6, '2026-11-06 15:30:00', 1200, 'Shipped', 'Hyderabad'),
(1007, 7, '2026-11-07 16:00:00', 7000, 'Pending', 'Chennai'),
(1008, 8, '2026-11-08 17:10:00', 5000, 'Delivered', 'Pune'),
(1009, 9, '2026-11-09 18:00:00', 1000, 'Cancelled', 'Jaipur'),
(1010, 10, '2026-11-10 19:30:00', 3000, 'Delivered', 'Nagpur');

INSERT INTO product VALUES
(101, 1, 'Laptop', 'HP Laptop', 55000, 20, DEFAULT),
(102, 2, 'T-Shirt', 'Cotton T-Shirt', 800, 100, DEFAULT),
(103, 3, 'Sofa', 'Three Seater Sofa', 25000, 10, DEFAULT),
(104, 4, 'Smartphone', 'Samsung Mobile', 20000, 30, DEFAULT),
(105, 5, 'Football', 'Leather Football', 1200, 50, DEFAULT),
(106, 6, 'Java Book', 'Core Java Book', 600, 40, DEFAULT),
(107, 7, 'Mixer', 'Kitchen Mixer', 3500, 15, DEFAULT),
(108, 8, 'Shoes', 'Running Shoes', 2500, 25, DEFAULT),
(109, 9, 'Face Cream', 'Skin Care Cream', 500, 60, DEFAULT),
(110, 10, 'Gaming Mouse', 'Wireless Gaming Mouse', 1500, 35, DEFAULT);

INSERT INTO order_items VALUES
(1, 1001, 101, 1, 55000, 55000),
(2, 1002, 102, 2, 800, 1600),
(3, 1003, 103, 1, 25000, 25000),
(4, 1004, 104, 1, 20000, 20000),
(5, 1005, 105, 2, 1200, 2400),
(6, 1006, 106, 2, 600, 1200),
(7, 1007, 107, 2, 3500, 7000),
(8, 1008, 108, 2, 2500, 5000),
(9, 1009, 109, 2, 500, 1000),
(10, 1010, 110, 2, 1500, 3000);

INSERT INTO payment VALUES
(5001, 1001, '2026-11-01 10:35:00', 'UPI', 55000, 'Success', 'TXN10001'),
(5002, 1002, '2026-11-02 11:05:00', 'Credit Card', 1600, 'Success', 'TXN10002'),
(5003, 1003, '2026-11-03 12:20:00', 'Debit Card', 25000, 'Success', 'TXN10003'),
(5004, 1004, '2026-11-04 13:25:00', 'UPI', 20000, 'Pending', 'TXN10004'),
(5005, 1005, '2026-11-05 14:05:00', 'Cash', 2400, 'Success', 'TXN10005'),
(5006, 1006, '2026-11-06 15:35:00', 'UPI', 1200, 'Success', 'TXN10006'),
(5007, 1007, '2026-11-07 16:05:00', 'Credit Card', 7000, 'Pending', 'TXN10007'),
(5008, 1008, '2026-11-08 17:15:00', 'UPI', 5000, 'Success', 'TXN10008'),
(5009, 1009, '2026-11-09 18:05:00', 'Debit Card', 1000, 'Failed', 'TXN10009'),
(5010, 1010, '2026-11-10 19:35:00', 'UPI', 3000, 'Success', 'TXN10010');


