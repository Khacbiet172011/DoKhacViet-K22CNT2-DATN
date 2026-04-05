-- Tạo database
CREATE DATABASE IF NOT EXISTS car_shop;
USE car_shop;

-- 1_users: tất cả người dùng (customer, seller, admin)
CREATE TABLE IF NOT EXISTS `1_users` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('customer','seller','admin') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2_admin: admin riêng
CREATE TABLE IF NOT EXISTS `2_admin` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `1_users`(id)
);

-- 3_seller: chuyên viên bán hàng
CREATE TABLE IF NOT EXISTS `3_seller` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `1_users`(id)
);

-- 4_categories: loại xe (SUV, Sedan, Hatchback…)
CREATE TABLE IF NOT EXISTS `4_categories` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- 5_cars: thông tin xe
CREATE TABLE IF NOT EXISTS `5_cars` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    brand VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES `4_categories`(id)
);

-- 6_orders: đơn hàng
CREATE TABLE IF NOT EXISTS `6_orders` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    status ENUM('pending','confirmed','delivered') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `1_users`(id)
);

-- 7_order_items: chi tiết từng xe trong đơn
CREATE TABLE IF NOT EXISTS `7_order_items` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    car_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT DEFAULT 1,
    FOREIGN KEY (order_id) REFERENCES `6_orders`(id),
    FOREIGN KEY (car_id) REFERENCES `5_cars`(id)
);

-- 8_payments: thanh toán
CREATE TABLE IF NOT EXISTS `8_payments` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    method ENUM('cash','card','online') DEFAULT 'cash',
    status ENUM('pending','completed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES `6_orders`(id)
);

-- 9_contacts: yêu cầu tư vấn / chat với seller
CREATE TABLE IF NOT EXISTS `9_contacts` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    seller_id INT,
    subject VARCHAR(100),
    message TEXT,
    status ENUM('new','processed') DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `1_users`(id),
    FOREIGN KEY (seller_id) REFERENCES `3_seller`(id)
);

-- 10_reviews: đánh giá xe
CREATE TABLE IF NOT EXISTS `10_reviews` (
    id INT AUTO_INCREMENT PRIMARY KEY,
    car_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT CHECK (rating >=1 AND rating <=5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (car_id) REFERENCES `5_cars`(id),
    FOREIGN KEY (user_id) REFERENCES `1_users`(id)
);