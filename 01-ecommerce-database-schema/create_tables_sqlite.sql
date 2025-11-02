-- E-Commerce Database Schema - SQLite Compatible DDL Script
-- Created: September 2025
-- Database: SQLite Compatible

-- ============================================
-- 1. USERS TABLE
-- ============================================
CREATE TABLE Users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT 1,
    user_type TEXT DEFAULT 'customer' CHECK (user_type IN ('customer', 'admin'))
);

CREATE INDEX idx_username ON Users(username);
CREATE INDEX idx_email ON Users(email);
CREATE INDEX idx_user_type ON Users(user_type);

-- ============================================
-- 2. ADDRESSES TABLE
-- ============================================
CREATE TABLE Addresses (
    address_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    address_type TEXT NOT NULL CHECK (address_type IN ('billing', 'shipping', 'both')),
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT 0,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_addresses_user_id ON Addresses(user_id);
CREATE INDEX idx_address_type ON Addresses(address_type);
CREATE INDEX idx_country ON Addresses(country);

-- ============================================
-- 3. CATEGORIES TABLE (Hierarchical)
-- ============================================
CREATE TABLE Categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER,
    is_active BOOLEAN DEFAULT 1,
    sort_order INTEGER DEFAULT 0,
    
    FOREIGN KEY (parent_category_id) REFERENCES Categories(category_id) ON DELETE SET NULL
);

CREATE INDEX idx_parent_category ON Categories(parent_category_id);
CREATE INDEX idx_category_name ON Categories(category_name);
CREATE INDEX idx_categories_is_active ON Categories(is_active);

-- ============================================
-- 4. BRANDS TABLE
-- ============================================
CREATE TABLE Brands (
    brand_id INTEGER PRIMARY KEY AUTOINCREMENT,
    brand_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    website_url VARCHAR(255),
    logo_url VARCHAR(255),
    is_active BOOLEAN DEFAULT 1
);

CREATE INDEX idx_brand_name ON Brands(brand_name);
CREATE INDEX idx_brands_is_active ON Brands(is_active);

-- ============================================
-- 5. PRODUCTS TABLE
-- ============================================
CREATE TABLE Products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    category_id INTEGER NOT NULL,
    brand_id INTEGER NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    cost_price DECIMAL(10,2) CHECK (cost_price >= 0),
    weight DECIMAL(8,2),
    dimensions VARCHAR(100),
    is_active BOOLEAN DEFAULT 1,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (category_id) REFERENCES Categories(category_id),
    FOREIGN KEY (brand_id) REFERENCES Brands(brand_id)
);

CREATE INDEX idx_products_category_id ON Products(category_id);
CREATE INDEX idx_products_brand_id ON Products(brand_id);
CREATE INDEX idx_sku ON Products(sku);
CREATE INDEX idx_product_name ON Products(product_name);
CREATE INDEX idx_price ON Products(price);
CREATE INDEX idx_products_is_active ON Products(is_active);

-- ============================================
-- 6. PRODUCT_VARIANTS TABLE
-- ============================================
CREATE TABLE Product_Variants (
    variant_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL,
    variant_name VARCHAR(100) NOT NULL,
    variant_value VARCHAR(100) NOT NULL,
    price_adjustment DECIMAL(10,2) DEFAULT 0.00,
    stock_quantity INTEGER DEFAULT 0 CHECK (stock_quantity >= 0),
    sku_suffix VARCHAR(50),
    
    FOREIGN KEY (product_id) REFERENCES Products(product_id) ON DELETE CASCADE,
    UNIQUE (product_id, variant_name, variant_value)
);

CREATE INDEX idx_variants_product_id ON Product_Variants(product_id);
CREATE INDEX idx_variant_name ON Product_Variants(variant_name);

-- ============================================
-- 7. INVENTORY TABLE
-- ============================================
CREATE TABLE Inventory (
    inventory_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER UNIQUE NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    minimum_stock_level INTEGER DEFAULT 0 CHECK (minimum_stock_level >= 0),
    maximum_stock_level INTEGER,
    reorder_point INTEGER DEFAULT 0 CHECK (reorder_point >= 0),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    warehouse_location VARCHAR(100),
    
    FOREIGN KEY (product_id) REFERENCES Products(product_id) ON DELETE CASCADE
);

CREATE INDEX idx_inventory_product_id ON Inventory(product_id);
CREATE INDEX idx_quantity_in_stock ON Inventory(quantity_in_stock);
CREATE INDEX idx_reorder_point ON Inventory(reorder_point);

-- ============================================
-- 8. PAYMENT_METHODS TABLE
-- ============================================
CREATE TABLE Payment_Methods (
    payment_method_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    method_type TEXT NOT NULL CHECK (method_type IN ('credit_card', 'debit_card', 'paypal', 'bank_transfer')),
    card_last_four VARCHAR(4),
    expiry_month INTEGER CHECK (expiry_month BETWEEN 1 AND 12),
    expiry_year INTEGER,
    cardholder_name VARCHAR(100),
    is_default BOOLEAN DEFAULT 0,
    is_active BOOLEAN DEFAULT 1,
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_payment_user_id ON Payment_Methods(user_id);
CREATE INDEX idx_method_type ON Payment_Methods(method_type);
CREATE INDEX idx_payment_is_default ON Payment_Methods(is_default);

-- ============================================
-- 9. ORDERS TABLE
-- ============================================
CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    order_status TEXT DEFAULT 'pending' CHECK (order_status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    tax_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (tax_amount >= 0),
    shipping_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (shipping_amount >= 0),
    discount_amount DECIMAL(10,2) DEFAULT 0.00 CHECK (discount_amount >= 0),
    billing_address_id INTEGER NOT NULL,
    shipping_address_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    delivery_date TIMESTAMP,
    notes TEXT,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (billing_address_id) REFERENCES Addresses(address_id),
    FOREIGN KEY (shipping_address_id) REFERENCES Addresses(address_id)
);

CREATE INDEX idx_orders_user_id ON Orders(user_id);
CREATE INDEX idx_order_number ON Orders(order_number);
CREATE INDEX idx_order_status ON Orders(order_status);
CREATE INDEX idx_order_date ON Orders(order_date);
CREATE INDEX idx_billing_address ON Orders(billing_address_id);
CREATE INDEX idx_shipping_address ON Orders(shipping_address_id);

-- ============================================
-- 10. ORDER_ITEMS TABLE
-- ============================================
CREATE TABLE Order_Items (
    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    variant_id INTEGER,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    product_name_snapshot VARCHAR(255) NOT NULL,
    product_sku_snapshot VARCHAR(100) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (variant_id) REFERENCES Product_Variants(variant_id)
);

CREATE INDEX idx_order_items_order_id ON Order_Items(order_id);
CREATE INDEX idx_order_items_product_id ON Order_Items(product_id);
CREATE INDEX idx_order_items_variant_id ON Order_Items(variant_id);

-- ============================================
-- 11. SHOPPING_CART TABLE
-- ============================================
CREATE TABLE Shopping_Cart (
    cart_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    variant_id INTEGER,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES Product_Variants(variant_id) ON DELETE CASCADE,
    UNIQUE (user_id, product_id, variant_id)
);

CREATE INDEX idx_cart_user_id ON Shopping_Cart(user_id);
CREATE INDEX idx_cart_product_id ON Shopping_Cart(product_id);
CREATE INDEX idx_date_added ON Shopping_Cart(date_added);

-- ============================================
-- 12. PAYMENTS TABLE
-- ============================================
CREATE TABLE Payments (
    payment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    payment_method_id INTEGER NOT NULL,
    transaction_id VARCHAR(100) UNIQUE,
    payment_status TEXT DEFAULT 'pending' CHECK (payment_status IN ('pending', 'completed', 'failed', 'refunded')),
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    gateway_response TEXT,
    notes TEXT,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (payment_method_id) REFERENCES Payment_Methods(payment_method_id)
);

CREATE INDEX idx_payments_order_id ON Payments(order_id);
CREATE INDEX idx_payments_method_id ON Payments(payment_method_id);
CREATE INDEX idx_transaction_id ON Payments(transaction_id);
CREATE INDEX idx_payment_status ON Payments(payment_status);
CREATE INDEX idx_payment_date ON Payments(payment_date);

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