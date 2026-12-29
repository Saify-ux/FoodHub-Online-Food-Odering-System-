-- FoodHub | Online Food Ordering System | MySQL 5.7+ / MariaDB
-- Import the file once using phpMyAdmin. Existing data is not dropped.
CREATE DATABASE IF NOT EXISTS foodhub CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE foodhub;

CREATE TABLE IF NOT EXISTS users (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  phone VARCHAR(30) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('customer','admin') NOT NULL DEFAULT 'customer',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS categories (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS food_items (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_id INT UNSIGNED NOT NULL,
  name VARCHAR(120) NOT NULL,
  description VARCHAR(500) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  image_path VARCHAR(255) NOT NULL DEFAULT '',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS orders (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_number VARCHAR(32) NOT NULL UNIQUE,
  customer_id INT UNSIGNED NOT NULL,
  total DECIMAL(12,2) NOT NULL,
  status ENUM('Pending','Preparing','Completed') NOT NULL DEFAULT 'Pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES users(id) ON DELETE RESTRICT,
  INDEX idx_customer_orders (customer_id, created_at),
  INDEX idx_order_status (status)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS order_items (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_id INT UNSIGNED NOT NULL,
  food_item_id INT UNSIGNED NULL,
  item_name VARCHAR(120) NOT NULL,
  quantity INT UNSIGNED NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (food_item_id) REFERENCES food_items(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Local demonstration accounts only. Change passwords before deployment.
INSERT IGNORE INTO users (name,email,phone,password_hash,role) VALUES
('FoodHub Administrator','admin@foodhub.local','03000000000','$2y$12$/1eUg7qyUwtvRWiE0gtI7eKaT1fZa6TEJqlv.MYBgYL1k2HUQzOOW','admin'),
('Demo Customer','demo@foodhub.local','03123456789','$2y$12$VMsRszRjtQ.HpOELhAFXjO3cLBiO12nvuQtIaRo0wZvEacFpxvOku','customer');

INSERT IGNORE INTO categories (id,name) VALUES (1,'Burgers'),(2,'Pizza'),(3,'Desi'),(4,'Pasta'),(5,'Sides'),(6,'Drinks');
INSERT IGNORE INTO food_items (id,category_id,name,description,price,image_path) VALUES
(1,1,'Crispy Zinger Burger','Crunchy fried chicken, fresh lettuce and house sauce in a toasted bun.',450.00,'asset:zinger'),
(2,2,'Chicken Tikka Pizza','Oven-baked pizza with smoky chicken tikka, peppers and melted mozzarella.',850.00,'asset:pizza'),
(3,3,'Chicken Biryani','Aromatic basmati rice, spiced chicken and traditional herbs.',350.00,'asset:biryani'),
(4,4,'Creamy Chicken Pasta','Tender chicken and fettuccine tossed in a rich, creamy sauce.',580.00,'asset:pasta'),
(5,5,'Golden Fries','Crispy golden fries served with a classic dipping sauce.',220.00,'asset:fries'),
(6,6,'Mango Shake','A cold, creamy mango milkshake made with real mango.',280.00,'asset:shake');
