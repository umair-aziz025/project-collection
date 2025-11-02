-- E-Commerce Database Schema - DDL Script
-- Created: September 2025
-- Database: MySQL/PostgreSQL Compatible

-- Create Database
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- ============================================
-- 1. USERS TABLE
-- ============================================
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT TRUE,
    user_type ENUM('customer', 'admin') DEFAULT 'customer',
    
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_user_type (user_type)
);

-- ============================================
-- 2. ADDRESSES TABLE
-- ============================================
CREATE TABLE Addresses (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    address_type ENUM('billing', 'shipping', 'both') NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    INDEX idx_user_id (user_id),
    INDEX idx_address_type (address_type),
    INDEX idx_country (country)
);

-- ============================================
-- 3. CATEGORIES TABLE (Hierarchical)
-- ============================================
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    sort_order INT DEFAULT 0,
    
    FOREIGN KEY (parent_category_id) REFERENCES Categories(category_id) 
        ON DELETE SET NULL ON UPDATE CASCADE,
    
    INDEX idx_parent_category (parent_category_id),
    INDEX idx_category_name (category_name),
    INDEX idx_is_active (is_active)
);

-- ============================================
-- 4. BRANDS TABLE
-- ============================================
CREATE TABLE Brands (
    brand_id INT AUTO_INCREMENT PRIMARY KEY,
    brand_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    website_url VARCHAR(255),
    logo_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    
    INDEX idx_brand_name (brand_name),
    INDEX idx_is_active (is_active)
);

-- ============================================
-- 5. PRODUCTS TABLE
-- ============================================
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INT NOT NULL,
    brand_id INT NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    cost_price DECIMAL(10,2) CHECK (cost_price >= 0),
    weight DECIMAL(8,2),
    dimensions VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    INDEX idx_category_id (category_id),
    INDEX idx_brand_id (brand_id),
    INDEX idx_sku (sku),
    INDEX idx_product_name (product_name),
    INDEX idx_price (price),
    INDEX idx_is_active (is_active)
);

-- ============================================
-- 6. PRODUCT_VARIANTS TABLE
-- ============================================
CREATE TABLE Product_Variants (
    variant_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    variant_name VARCHAR(100) NOT NULL,
    variant_value VARCHAR(100) NOT NULL,
    price_adjustment DECIMAL(10,2) DEFAULT 0.00,
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    sku_suffix VARCHAR(50),
    
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    UNIQUE KEY unique_product_variant (product_id, variant_name, variant_value),
    INDEX idx_product_id (product_id),
    INDEX idx_variant_name (variant_name)
);

-- ============================================
-- 7. INVENTORY TABLE
-- ============================================
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT UNIQUE NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    minimum_stock_level INT DEFAULT 0 CHECK (minimum_stock_level >= 0),
    maximum_stock_level INT CHECK (maximum_stock_level >= minimum_stock_level),
    reorder_point INT DEFAULT 0 CHECK (reorder_point >= 0),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    warehouse_location VARCHAR(100),
    
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    INDEX idx_product_id (product_id),
    INDEX idx_quantity_in_stock (quantity_in_stock),
    INDEX idx_reorder_point (reorder_point)
);

-- ============================================
-- 8. PAYMENT_METHODS TABLE
-- ============================================
CREATE TABLE Payment_Methods (
    payment_method_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    method_type ENUM('credit_card', 'debit_card', 'paypal', 'bank_transfer') NOT NULL,
    card_last_four VARCHAR(4),
    expiry_month INT CHECK (expiry_month BETWEEN 1 AND 12),
    expiry_year INT CHECK (expiry_year >= YEAR(CURDATE())),
    cardholder_name VARCHAR(100),
    is_default BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    INDEX idx_user_id (user_id),
    INDEX idx_method_type (method_type),
    INDEX idx_is_default (is_default)
);

-- ============================================
-- 9. ORDERS TABLE
-- ============================================
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    order_status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    tax_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (tax_amount >= 0),
    shipping_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (shipping_amount >= 0),
    discount_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (discount_amount >= 0),
    billing_address_id INT NOT NULL,
    shipping_address_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP NULL,
    delivery_date TIMESTAMP NULL,
    notes TEXT,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (billing_address_id) REFERENCES Addresses(address_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (shipping_address_id) REFERENCES Addresses(address_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    INDEX idx_user_id (user_id),
    INDEX idx_order_number (order_number),
    INDEX idx_order_status (order_status),
    INDEX idx_order_date (order_date),
    INDEX idx_billing_address (billing_address_id),
    INDEX idx_shipping_address (shipping_address_id)
);

-- ============================================
-- 10. ORDER_ITEMS TABLE
-- ============================================
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    variant_id INT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    product_name_snapshot VARCHAR(255) NOT NULL,
    product_sku_snapshot VARCHAR(100) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES Product_Variants(variant_id) 
        ON DELETE SET NULL ON UPDATE CASCADE,
    
    INDEX idx_order_id (order_id),
    INDEX idx_product_id (product_id),
    INDEX idx_variant_id (variant_id)
);

-- ============================================
-- 11. SHOPPING_CART TABLE
-- ============================================
CREATE TABLE Shopping_Cart (
    cart_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    variant_id INT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES Product_Variants(variant_id) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    
    UNIQUE KEY unique_user_product_variant (user_id, product_id, variant_id),
    INDEX idx_user_id (user_id),
    INDEX idx_product_id (product_id),
    INDEX idx_date_added (date_added)
);

-- ============================================
-- 12. PAYMENTS TABLE
-- ============================================
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method_id INT NOT NULL,
    transaction_id VARCHAR(100) UNIQUE,
    payment_status ENUM('pending', 'completed', 'failed', 'refunded') DEFAULT 'pending',
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    gateway_response TEXT,
    notes TEXT,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (payment_method_id) REFERENCES Payment_Methods(payment_method_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE,
    
    INDEX idx_order_id (order_id),
    INDEX idx_payment_method_id (payment_method_id),
    INDEX idx_transaction_id (transaction_id),
    INDEX idx_payment_status (payment_status),
    INDEX idx_payment_date (payment_date)
);

-- ============================================
-- TRIGGERS FOR DATA INTEGRITY
-- ============================================

-- Trigger to update total_price in Order_Items
DELIMITER //
CREATE TRIGGER tr_order_items_total_price 
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
    SET NEW.total_price = NEW.quantity * NEW.unit_price;
END//

CREATE TRIGGER tr_order_items_total_price_update 
BEFORE UPDATE ON Order_Items
FOR EACH ROW
BEGIN
    SET NEW.total_price = NEW.quantity * NEW.unit_price;
END//
DELIMITER ;

-- Trigger to ensure only one default address per user per type
DELIMITER //
CREATE TRIGGER tr_address_default_check 
BEFORE INSERT ON Addresses
FOR EACH ROW
BEGIN
    IF NEW.is_default = TRUE THEN
        UPDATE Addresses 
        SET is_default = FALSE 
        WHERE user_id = NEW.user_id 
        AND address_type = NEW.address_type 
        AND is_default = TRUE;
    END IF;
END//

CREATE TRIGGER tr_address_default_check_update 
BEFORE UPDATE ON Addresses
FOR EACH ROW
BEGIN
    IF NEW.is_default = TRUE AND OLD.is_default = FALSE THEN
        UPDATE Addresses 
        SET is_default = FALSE 
        WHERE user_id = NEW.user_id 
        AND address_type = NEW.address_type 
        AND address_id != NEW.address_id 
        AND is_default = TRUE;
    END IF;
END//
DELIMITER ;

-- Trigger to ensure only one default payment method per user
DELIMITER //
CREATE TRIGGER tr_payment_method_default_check 
BEFORE INSERT ON Payment_Methods
FOR EACH ROW
BEGIN
    IF NEW.is_default = TRUE THEN
        UPDATE Payment_Methods 
        SET is_default = FALSE 
        WHERE user_id = NEW.user_id 
        AND is_default = TRUE;
    END IF;
END//

CREATE TRIGGER tr_payment_method_default_check_update 
BEFORE UPDATE ON Payment_Methods
FOR EACH ROW
BEGIN
    IF NEW.is_default = TRUE AND OLD.is_default = FALSE THEN
        UPDATE Payment_Methods 
        SET is_default = FALSE 
        WHERE user_id = NEW.user_id 
        AND payment_method_id != NEW.payment_method_id 
        AND is_default = TRUE;
    END IF;
END//
DELIMITER ;

-- ============================================
-- VIEWS FOR COMMON QUERIES
-- ============================================

-- View for product details with category and brand info
CREATE VIEW v_product_details AS
SELECT 
    p.product_id,
    p.product_name,
    p.description,
    p.sku,
    p.price,
    p.weight,
    p.dimensions,
    p.is_active,
    c.category_name,
    b.brand_name,
    i.quantity_in_stock,
    i.minimum_stock_level,
    p.date_created,
    p.date_modified
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
JOIN Brands b ON p.brand_id = b.brand_id
LEFT JOIN Inventory i ON p.product_id = i.product_id;

-- View for order summary
CREATE VIEW v_order_summary AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_status,
    u.username,
    u.first_name,
    u.last_name,
    u.email,
    o.total_amount,
    o.tax_amount,
    o.shipping_amount,
    o.discount_amount,
    o.order_date,
    o.shipped_date,
    o.delivery_date,
    COUNT(oi.order_item_id) as total_items
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
LEFT JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY o.order_id;

-- View for user cart with product details
CREATE VIEW v_user_cart AS
SELECT 
    sc.cart_id,
    sc.user_id,
    u.username,
    p.product_name,
    p.price,
    pv.variant_name,
    pv.variant_value,
    sc.quantity,
    (p.price + COALESCE(pv.price_adjustment, 0)) * sc.quantity as line_total,
    sc.date_added,
    sc.date_modified
FROM Shopping_Cart sc
JOIN Users u ON sc.user_id = u.user_id
JOIN Products p ON sc.product_id = p.product_id
LEFT JOIN Product_Variants pv ON sc.variant_id = pv.variant_id;

-- ============================================
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================

-- Additional indexes for better query performance
CREATE INDEX idx_products_price_range ON Products(price, is_active);
CREATE INDEX idx_orders_date_status ON Orders(order_date, order_status);
CREATE INDEX idx_order_items_product_order ON Order_Items(product_id, order_id);
CREATE INDEX idx_inventory_low_stock ON Inventory(quantity_in_stock, minimum_stock_level);
CREATE INDEX idx_payments_date_status ON Payments(payment_date, payment_status);

-- ============================================
-- COMMENTS FOR DOCUMENTATION
-- ============================================
ALTER TABLE Users COMMENT = 'Stores customer and admin user information';
ALTER TABLE Addresses COMMENT = 'User addresses for billing and shipping';
ALTER TABLE Categories COMMENT = 'Product categories with hierarchical structure';
ALTER TABLE Brands COMMENT = 'Product brands and manufacturers';
ALTER TABLE Products COMMENT = 'Main product catalog';
ALTER TABLE Product_Variants COMMENT = 'Product variations like size, color, etc.';
ALTER TABLE Inventory COMMENT = 'Product stock management';
ALTER TABLE Payment_Methods COMMENT = 'Customer payment methods';
ALTER TABLE Orders COMMENT = 'Customer orders';
ALTER TABLE Order_Items COMMENT = 'Individual items within orders';
ALTER TABLE Shopping_Cart COMMENT = 'User shopping cart items';
ALTER TABLE Payments COMMENT = 'Payment transactions and records';