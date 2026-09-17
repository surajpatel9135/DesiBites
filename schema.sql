CREATE DATABASE food_app; 
USE food_app;
DESC subscriptions;
select * from UserDetails;

CREATE TABLE address (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    full_name VARCHAR(100),
    mobile VARCHAR(20),
    address TEXT,
    city VARCHAR(50),
    pincode VARCHAR(10),
    landmark VARCHAR(100)
);
CREATE TABLE cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    item_name VARCHAR(200),
    price DECIMAL(10,2),
    quantity INT,
    subtotal DECIMAL(10,2),
     image VARCHAR(255)
);
CREATE TABLE delivery_location (
id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT,
latitude DOUBLE,
longitude DOUBLE
);
CREATE TABLE delivery_partners (
  partner_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100),
  phone VARCHAR(15),
  latitude DOUBLE,
  longitude DOUBLE,
  is_available BOOLEAN
);
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    item_name VARCHAR(200),
    price DECIMAL(10,2),
    quantity INT,
    subtotal DECIMAL(10,2),
    image VARCHAR(255)
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    partner_id INT,
    delivery_otp varchar(10),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_method VARCHAR(30),
    razorpay_order_id VARCHAR(100),
    razorpay_payment_id VARCHAR(100)
);

-- If you already have an existing database created from an older version of
-- this schema, run this instead of recreating the orders table:
-- ALTER TABLE orders ADD COLUMN payment_status VARCHAR(20) DEFAULT 'Pending';
-- ALTER TABLE orders ADD COLUMN payment_method VARCHAR(30);
-- ALTER TABLE orders ADD COLUMN razorpay_order_id VARCHAR(100);
-- ALTER TABLE orders ADD COLUMN razorpay_payment_id VARCHAR(100);
-- payment_status values used by the app: 'Pending', 'Paid', 'Failed', 'COD'
-- payment_method values used by the app: 'UPI', 'Card',
--   'Cash on Delivery', 'Pay Online on Delivery'
CREATE TABLE restaurants (
  restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100),
  latitude DOUBLE,
  longitude DOUBLE,
  address TEXT
);
CREATE TABLE users (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100),
  phone VARCHAR(15),
  latitude DOUBLE,
  longitude DOUBLE,
  address TEXT
);
Create Table Userdetails(
   Id int primary key auto_increment,
	  name varchar(200),
    Email varchar(200),
    Mobile bigint,
    Password varchar(200),
    latitude double,
    longitude double
);
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    password VARCHAR(200)
);

CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    food_name VARCHAR(100),
    price DECIMAL(10,2),
    plan_type VARCHAR(20),
    delivery_address TEXT,
    start_date DATE,
    end_date DATE,
    subscription_status VARCHAR(20) DEFAULT 'Active',
    restaurant_name VARCHAR(100),
    delivery_time VARCHAR(100),
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_method VARCHAR(30),
    razorpay_order_id VARCHAR(100),
    razorpay_payment_id VARCHAR(100)
);

-- If you already have an existing database created from an older version of
-- this schema, run this instead of recreating the subscriptions table:
-- ALTER TABLE subscriptions ADD COLUMN payment_status VARCHAR(20) DEFAULT 'Pending';
-- ALTER TABLE subscriptions ADD COLUMN payment_method VARCHAR(30);
-- ALTER TABLE subscriptions ADD COLUMN razorpay_order_id VARCHAR(100);
-- ALTER TABLE subscriptions ADD COLUMN razorpay_payment_id VARCHAR(100);
-- Subscriptions are always prepaid - payment_method will be 'UPI' or 'Card',
-- never Cash on Delivery.

INSERT INTO delivery_partners (name,phone,is_available)
VALUES
('suraj Kumar','6207618768',1),
('Rahul Kumar','6206518976',1);

INSERT INTO admin (username, password)
VALUES ('admin', 'admin123');