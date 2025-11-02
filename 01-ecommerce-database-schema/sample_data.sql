-- Sample Data for E-Commerce Database
-- Insert statements with realistic test data

-- ============================================
-- 1. INSERT SAMPLE USERS
-- ============================================
INSERT INTO Users (username, email, password_hash, first_name, last_name, phone, user_type) VALUES
('john_doe', 'john.doe@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'John', 'Doe', '555-0101', 'customer'),
('jane_smith', 'jane.smith@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Jane', 'Smith', '555-0102', 'customer'),
('admin_user', 'admin@ecommerce.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Admin', 'User', '555-0100', 'admin'),
('mike_wilson', 'mike.wilson@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Mike', 'Wilson', '555-0103', 'customer'),
('sarah_jones', 'sarah.jones@email.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Sarah', 'Jones', '555-0104', 'customer');

-- ============================================
-- 2. INSERT SAMPLE ADDRESSES
-- ============================================
INSERT INTO Addresses (user_id, address_type, street_address, city, state, postal_code, country, is_default) VALUES
(1, 'both', '123 Main Street', 'New York', 'NY', '10001', 'USA', TRUE),
(1, 'shipping', '456 Oak Avenue', 'Brooklyn', 'NY', '11201', 'USA', FALSE),
(2, 'billing', '789 Pine Road', 'Los Angeles', 'CA', '90210', 'USA', TRUE),
(2, 'shipping', '321 Elm Street', 'Beverly Hills', 'CA', '90210', 'USA', TRUE),
(4, 'both', '555 Maple Drive', 'Chicago', 'IL', '60601', 'USA', TRUE),
(5, 'both', '777 Cedar Lane', 'Miami', 'FL', '33101', 'USA', TRUE);

-- ============================================
-- 3. INSERT SAMPLE CATEGORIES (Hierarchical)
-- ============================================
INSERT INTO Categories (category_name, description, parent_category_id, sort_order) VALUES
-- Top level categories
('Electronics', 'Electronic devices and gadgets', NULL, 1),
('Clothing', 'Apparel and fashion items', NULL, 2),
('Home & Garden', 'Home improvement and garden items', NULL, 3),
('Sports & Outdoors', 'Sports equipment and outdoor gear', NULL, 4),

-- Electronics subcategories
('Smartphones', 'Mobile phones and accessories', 1, 1),
('Laptops', 'Notebook computers', 1, 2),
('Tablets', 'Tablet computers', 1, 3),
('Audio', 'Headphones, speakers, and audio equipment', 1, 4),

-- Clothing subcategories
('Men\'s Clothing', 'Clothing for men', 2, 1),
('Women\'s Clothing', 'Clothing for women', 2, 2),
('Shoes', 'Footwear for all', 2, 3),

-- Home & Garden subcategories
('Furniture', 'Home furniture', 3, 1),
('Kitchen', 'Kitchen appliances and tools', 3, 2);

-- ============================================
-- 4. INSERT SAMPLE BRANDS
-- ============================================
INSERT INTO Brands (brand_name, description, website_url) VALUES
('Apple', 'Premium technology products', 'https://www.apple.com'),
('Samsung', 'Electronics and mobile devices', 'https://www.samsung.com'),
('Nike', 'Athletic footwear and apparel', 'https://www.nike.com'),
('Adidas', 'Sports and lifestyle brand', 'https://www.adidas.com'),
('Sony', 'Consumer electronics', 'https://www.sony.com'),
('Dell', 'Computer technology', 'https://www.dell.com'),
('IKEA', 'Home furnishing retailer', 'https://www.ikea.com'),
('Levi\'s', 'Denim and casual wear', 'https://www.levi.com');

-- ============================================
-- 5. INSERT SAMPLE PRODUCTS
-- ============================================
INSERT INTO Products (product_name, description, category_id, brand_id, sku, price, cost_price, weight, dimensions) VALUES
-- Electronics
('iPhone 15 Pro', 'Latest Apple smartphone with advanced features', 5, 1, 'APPL-IP15P-128', 999.99, 700.00, 0.221, '5.77 x 2.78 x 0.32 inches'),
('MacBook Air M2', 'Lightweight laptop with M2 chip', 6, 1, 'APPL-MBA-M2-256', 1199.99, 850.00, 1.24, '11.97 x 8.46 x 0.44 inches'),
('Galaxy S24 Ultra', 'Samsung flagship smartphone', 5, 2, 'SAMS-GS24U-256', 1299.99, 900.00, 0.232, '6.40 x 3.11 x 0.34 inches'),
('iPad Pro 12.9"', 'Professional tablet with M2 chip', 7, 1, 'APPL-IPADP-129-256', 1099.99, 750.00, 0.682, '11.04 x 8.46 x 0.25 inches'),
('Sony WH-1000XM5', 'Noise-canceling wireless headphones', 8, 5, 'SONY-WH1000XM5-BLK', 399.99, 250.00, 0.250, '10.73 x 8.96 x 1.38 inches'),

-- Clothing
('Air Jordan 1 Retro', 'Classic basketball sneakers', 11, 3, 'NIKE-AJ1R-BLK-10', 169.99, 90.00, 1.5, '13 x 9 x 5 inches'),
('Levi\'s 501 Original Jeans', 'Classic straight-leg jeans', 9, 8, 'LEVI-501-BLUE-32X32', 79.99, 35.00, 0.8, 'N/A'),
('Ultraboost 22 Running Shoes', 'High-performance running shoes', 11, 4, 'ADID-UB22-WHT-9', 189.99, 95.00, 1.2, '12 x 8 x 4 inches'),

-- Home & Garden
('MALM Bed Frame', 'Modern bed frame with storage', 12, 7, 'IKEA-MALM-BED-QUEEN', 349.99, 180.00, 45.5, '83 x 66 x 15 inches'),
('HEMNES Dresser', '8-drawer dresser in white stain', 12, 7, 'IKEA-HEMNES-8DR-WHT', 299.99, 150.00, 112.0, '63 x 20 x 51 inches');

-- ============================================
-- 6. INSERT SAMPLE PRODUCT VARIANTS
-- ============================================
INSERT INTO Product_Variants (product_id, variant_name, variant_value, price_adjustment, stock_quantity) VALUES
-- iPhone variants
(1, 'Storage', '128GB', 0.00, 50),
(1, 'Storage', '256GB', 100.00, 30),
(1, 'Storage', '512GB', 300.00, 15),
(1, 'Color', 'Natural Titanium', 0.00, 45),
(1, 'Color', 'Blue Titanium', 0.00, 35),
(1, 'Color', 'White Titanium', 0.00, 25),

-- MacBook variants
(2, 'RAM', '8GB', 0.00, 25),
(2, 'RAM', '16GB', 200.00, 20),
(2, 'Storage', '256GB', 0.00, 30),
(2, 'Storage', '512GB', 200.00, 15),

-- Shoes variants
(6, 'Size', '8', 0.00, 10),
(6, 'Size', '9', 0.00, 15),
(6, 'Size', '10', 0.00, 20),
(6, 'Size', '11', 0.00, 12),
(6, 'Size', '12', 0.00, 8),

-- Jeans variants
(7, 'Size', '30x30', 0.00, 25),
(7, 'Size', '32x32', 0.00, 30),
(7, 'Size', '34x32', 0.00, 20),
(7, 'Size', '36x34', 0.00, 15);

-- ============================================
-- 7. INSERT SAMPLE INVENTORY
-- ============================================
INSERT INTO Inventory (product_id, quantity_in_stock, minimum_stock_level, maximum_stock_level, reorder_point, warehouse_location) VALUES
(1, 95, 10, 200, 20, 'Warehouse A - Section 1'),
(2, 45, 5, 100, 15, 'Warehouse A - Section 2'),
(3, 75, 8, 150, 18, 'Warehouse A - Section 1'),
(4, 60, 6, 120, 16, 'Warehouse A - Section 2'),
(5, 120, 15, 250, 30, 'Warehouse B - Section 1'),
(6, 65, 8, 150, 20, 'Warehouse C - Section 1'),
(7, 90, 12, 200, 25, 'Warehouse C - Section 2'),
(8, 55, 7, 140, 18, 'Warehouse C - Section 1'),
(9, 25, 3, 80, 10, 'Warehouse D - Section 1'),
(10, 18, 2, 60, 8, 'Warehouse D - Section 2');

-- ============================================
-- 8. INSERT SAMPLE PAYMENT METHODS
-- ============================================
INSERT INTO Payment_Methods (user_id, method_type, card_last_four, expiry_month, expiry_year, cardholder_name, is_default) VALUES
(1, 'credit_card', '1234', 12, 2026, 'John Doe', TRUE),
(1, 'paypal', NULL, NULL, NULL, 'John Doe', FALSE),
(2, 'credit_card', '5678', 8, 2025, 'Jane Smith', TRUE),
(4, 'debit_card', '9012', 5, 2027, 'Mike Wilson', TRUE),
(5, 'credit_card', '3456', 3, 2026, 'Sarah Jones', TRUE);

-- ============================================
-- 9. INSERT SAMPLE ORDERS
-- ============================================
INSERT INTO Orders (user_id, order_number, order_status, total_amount, tax_amount, shipping_amount, discount_amount, billing_address_id, shipping_address_id, notes) VALUES
(1, 'ORD-001-2024', 'delivered', 1199.99, 95.99, 0.00, 100.00, 1, 1, 'First-time customer discount applied'),
(2, 'ORD-002-2024', 'shipped', 469.98, 37.59, 15.99, 0.00, 3, 4, 'Express shipping requested'),
(1, 'ORD-003-2024', 'processing', 169.99, 13.59, 9.99, 0.00, 1, 2, 'Gift wrapping requested'),
(4, 'ORD-004-2024', 'pending', 649.98, 51.99, 12.99, 50.00, 5, 5, 'Loyalty discount applied'),
(5, 'ORD-005-2024', 'delivered', 79.99, 6.39, 7.99, 0.00, 6, 6, 'Standard shipping');

-- ============================================
-- 10. INSERT SAMPLE ORDER ITEMS
-- ============================================
INSERT INTO Order_Items (order_id, product_id, variant_id, quantity, unit_price, product_name_snapshot, product_sku_snapshot) VALUES
-- Order 1: MacBook Air
(1, 2, 7, 1, 1199.99, 'MacBook Air M2', 'APPL-MBA-M2-256'),

-- Order 2: Headphones + Shoes
(2, 5, NULL, 1, 399.99, 'Sony WH-1000XM5', 'SONY-WH1000XM5-BLK'),
(2, 6, 17, 1, 169.99, 'Air Jordan 1 Retro', 'NIKE-AJ1R-BLK-10'),

-- Order 3: Shoes only
(3, 6, 18, 1, 169.99, 'Air Jordan 1 Retro', 'NIKE-AJ1R-BLK-10'),

-- Order 4: iPhone + iPad
(4, 1, 2, 1, 1099.99, 'iPhone 15 Pro', 'APPL-IP15P-128'),
(4, 4, NULL, 1, 1099.99, 'iPad Pro 12.9"', 'APPL-IPADP-129-256'),

-- Order 5: Jeans
(5, 7, 19, 1, 79.99, 'Levi\'s 501 Original Jeans', 'LEVI-501-BLUE-32X32');

-- ============================================
-- 11. INSERT SAMPLE SHOPPING CART
-- ============================================
INSERT INTO Shopping_Cart (user_id, product_id, variant_id, quantity) VALUES
(1, 3, NULL, 1),    -- John has Galaxy S24 Ultra in cart
(1, 8, 21, 1),      -- John has Ultraboost shoes in cart
(2, 9, NULL, 1),    -- Jane has MALM bed in cart
(4, 5, NULL, 2),    -- Mike has 2 Sony headphones in cart
(5, 10, NULL, 1);   -- Sarah has HEMNES dresser in cart

-- ============================================
-- 12. INSERT SAMPLE PAYMENTS
-- ============================================
INSERT INTO Payments (order_id, payment_method_id, transaction_id, payment_status, amount, gateway_response) VALUES
(1, 1, 'TXN-001-2024-0001', 'completed', 1199.99, 'Payment successful - Authorization code: AUTH123456'),
(2, 3, 'TXN-002-2024-0001', 'completed', 469.98, 'Payment successful - Authorization code: AUTH789012'),
(3, 1, 'TXN-003-2024-0001', 'pending', 169.99, 'Payment processing'),
(4, 4, 'TXN-004-2024-0001', 'failed', 649.98, 'Insufficient funds'),
(4, 4, 'TXN-004-2024-0002', 'completed', 649.98, 'Payment successful - Authorization code: AUTH345678'),
(5, 5, 'TXN-005-2024-0001', 'completed', 79.99, 'Payment successful - Authorization code: AUTH901234');

-- ============================================
-- UPDATE INVENTORY AFTER SALES
-- ============================================
-- Reduce inventory quantities based on completed orders
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE product_id = 2; -- MacBook sold
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE product_id = 5; -- Sony headphones sold
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 2 WHERE product_id = 6; -- Air Jordans sold (2 pairs)
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE product_id = 1; -- iPhone sold
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE product_id = 4; -- iPad sold
UPDATE Inventory SET quantity_in_stock = quantity_in_stock - 1 WHERE product_id = 7; -- Jeans sold

-- ============================================
-- VERIFICATION QUERIES
-- ============================================

-- Check user count
-- SELECT COUNT(*) as total_users FROM Users;

-- Check product count by category
-- SELECT c.category_name, COUNT(p.product_id) as product_count 
-- FROM Categories c 
-- LEFT JOIN Products p ON c.category_id = p.category_id 
-- GROUP BY c.category_id, c.category_name;

-- Check order summary
-- SELECT * FROM v_order_summary ORDER BY order_date DESC;

-- Check low stock items
-- SELECT p.product_name, i.quantity_in_stock, i.minimum_stock_level
-- FROM Products p 
-- JOIN Inventory i ON p.product_id = i.product_id 
-- WHERE i.quantity_in_stock <= i.minimum_stock_level;

-- Check user shopping carts
-- SELECT * FROM v_user_cart ORDER BY user_id, date_added;