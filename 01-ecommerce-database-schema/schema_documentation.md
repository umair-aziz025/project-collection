# E-Commerce Database Schema

## Overview
This document describes a normalized database schema for an E-Commerce system with 12 entities, designed following normalization principles up to 3NF (Third Normal Form).

## Database Entities

### 1. Users
**Description**: Stores customer and admin user information
- **Primary Key**: user_id (INT, AUTO_INCREMENT)
- **Attributes**:
  - user_id (INT) - Primary Key
  - username (VARCHAR(50)) - Unique, Not Null
  - email (VARCHAR(100)) - Unique, Not Null
  - password_hash (VARCHAR(255)) - Not Null
  - first_name (VARCHAR(50)) - Not Null
  - last_name (VARCHAR(50)) - Not Null
  - phone (VARCHAR(15))
  - date_created (TIMESTAMP) - Default CURRENT_TIMESTAMP
  - last_login (TIMESTAMP)
  - is_active (BOOLEAN) - Default TRUE
  - user_type (ENUM('customer', 'admin')) - Default 'customer'

### 2. Addresses
**Description**: Stores user addresses (normalized to handle multiple addresses per user)
- **Primary Key**: address_id (INT, AUTO_INCREMENT)
- **Foreign Key**: user_id references Users(user_id)
- **Attributes**:
  - address_id (INT) - Primary Key
  - user_id (INT) - Foreign Key
  - address_type (ENUM('billing', 'shipping', 'both')) - Not Null
  - street_address (VARCHAR(255)) - Not Null
  - city (VARCHAR(100)) - Not Null
  - state (VARCHAR(100)) - Not Null
  - postal_code (VARCHAR(20)) - Not Null
  - country (VARCHAR(100)) - Not Null
  - is_default (BOOLEAN) - Default FALSE

### 3. Categories
**Description**: Product categories with hierarchical structure
- **Primary Key**: category_id (INT, AUTO_INCREMENT)
- **Foreign Key**: parent_category_id references Categories(category_id)
- **Attributes**:
  - category_id (INT) - Primary Key
  - category_name (VARCHAR(100)) - Not Null
  - description (TEXT)
  - parent_category_id (INT) - Foreign Key (Self-referencing)
  - is_active (BOOLEAN) - Default TRUE
  - sort_order (INT) - Default 0

### 4. Brands
**Description**: Product brands/manufacturers
- **Primary Key**: brand_id (INT, AUTO_INCREMENT)
- **Attributes**:
  - brand_id (INT) - Primary Key
  - brand_name (VARCHAR(100)) - Unique, Not Null
  - description (TEXT)
  - website_url (VARCHAR(255))
  - logo_url (VARCHAR(255))
  - is_active (BOOLEAN) - Default TRUE

### 5. Products
**Description**: Main product information
- **Primary Key**: product_id (INT, AUTO_INCREMENT)
- **Foreign Keys**: 
  - category_id references Categories(category_id)
  - brand_id references Brands(brand_id)
- **Attributes**:
  - product_id (INT) - Primary Key
  - product_name (VARCHAR(255)) - Not Null
  - description (TEXT)
  - category_id (INT) - Foreign Key
  - brand_id (INT) - Foreign Key
  - sku (VARCHAR(100)) - Unique, Not Null
  - price (DECIMAL(10,2)) - Not Null
  - cost_price (DECIMAL(10,2))
  - weight (DECIMAL(8,2))
  - dimensions (VARCHAR(100))
  - is_active (BOOLEAN) - Default TRUE
  - date_created (TIMESTAMP) - Default CURRENT_TIMESTAMP
  - date_modified (TIMESTAMP) - On Update CURRENT_TIMESTAMP

### 6. Product_Variants
**Description**: Product variations (size, color, etc.)
- **Primary Key**: variant_id (INT, AUTO_INCREMENT)
- **Foreign Key**: product_id references Products(product_id)
- **Attributes**:
  - variant_id (INT) - Primary Key
  - product_id (INT) - Foreign Key
  - variant_name (VARCHAR(100)) - Not Null
  - variant_value (VARCHAR(100)) - Not Null
  - price_adjustment (DECIMAL(10,2)) - Default 0.00
  - stock_quantity (INT) - Default 0
  - sku_suffix (VARCHAR(50))

### 7. Inventory
**Description**: Product stock management
- **Primary Key**: inventory_id (INT, AUTO_INCREMENT)
- **Foreign Key**: product_id references Products(product_id)
- **Attributes**:
  - inventory_id (INT) - Primary Key
  - product_id (INT) - Foreign Key
  - quantity_in_stock (INT) - Not Null, Default 0
  - minimum_stock_level (INT) - Default 0
  - maximum_stock_level (INT)
  - reorder_point (INT) - Default 0
  - last_updated (TIMESTAMP) - On Update CURRENT_TIMESTAMP
  - warehouse_location (VARCHAR(100))

### 8. Orders
**Description**: Customer orders
- **Primary Key**: order_id (INT, AUTO_INCREMENT)
- **Foreign Keys**:
  - user_id references Users(user_id)
  - billing_address_id references Addresses(address_id)
  - shipping_address_id references Addresses(address_id)
- **Attributes**:
  - order_id (INT) - Primary Key
  - user_id (INT) - Foreign Key
  - order_number (VARCHAR(50)) - Unique, Not Null
  - order_status (ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled'))
  - total_amount (DECIMAL(10,2)) - Not Null
  - tax_amount (DECIMAL(10,2)) - Default 0.00
  - shipping_amount (DECIMAL(10,2)) - Default 0.00
  - discount_amount (DECIMAL(10,2)) - Default 0.00
  - billing_address_id (INT) - Foreign Key
  - shipping_address_id (INT) - Foreign Key
  - order_date (TIMESTAMP) - Default CURRENT_TIMESTAMP
  - shipped_date (TIMESTAMP)
  - delivery_date (TIMESTAMP)
  - notes (TEXT)

### 9. Order_Items
**Description**: Individual items within an order
- **Primary Key**: order_item_id (INT, AUTO_INCREMENT)
- **Foreign Keys**:
  - order_id references Orders(order_id)
  - product_id references Products(product_id)
  - variant_id references Product_Variants(variant_id)
- **Attributes**:
  - order_item_id (INT) - Primary Key
  - order_id (INT) - Foreign Key
  - product_id (INT) - Foreign Key
  - variant_id (INT) - Foreign Key (Optional)
  - quantity (INT) - Not Null
  - unit_price (DECIMAL(10,2)) - Not Null
  - total_price (DECIMAL(10,2)) - Not Null
  - product_name_snapshot (VARCHAR(255)) - Historical data
  - product_sku_snapshot (VARCHAR(100)) - Historical data

### 10. Shopping_Cart
**Description**: User shopping cart items
- **Primary Key**: cart_id (INT, AUTO_INCREMENT)
- **Foreign Keys**:
  - user_id references Users(user_id)
  - product_id references Products(product_id)
  - variant_id references Product_Variants(variant_id)
- **Attributes**:
  - cart_id (INT) - Primary Key
  - user_id (INT) - Foreign Key
  - product_id (INT) - Foreign Key
  - variant_id (INT) - Foreign Key (Optional)
  - quantity (INT) - Not Null
  - date_added (TIMESTAMP) - Default CURRENT_TIMESTAMP
  - date_modified (TIMESTAMP) - On Update CURRENT_TIMESTAMP

### 11. Payment_Methods
**Description**: Customer payment methods
- **Primary Key**: payment_method_id (INT, AUTO_INCREMENT)
- **Foreign Key**: user_id references Users(user_id)
- **Attributes**:
  - payment_method_id (INT) - Primary Key
  - user_id (INT) - Foreign Key
  - method_type (ENUM('credit_card', 'debit_card', 'paypal', 'bank_transfer'))
  - card_last_four (VARCHAR(4))
  - expiry_month (INT)
  - expiry_year (INT)
  - cardholder_name (VARCHAR(100))
  - is_default (BOOLEAN) - Default FALSE
  - is_active (BOOLEAN) - Default TRUE
  - date_added (TIMESTAMP) - Default CURRENT_TIMESTAMP

### 12. Payments
**Description**: Payment transactions
- **Primary Key**: payment_id (INT, AUTO_INCREMENT)
- **Foreign Keys**:
  - order_id references Orders(order_id)
  - payment_method_id references Payment_Methods(payment_method_id)
- **Attributes**:
  - payment_id (INT) - Primary Key
  - order_id (INT) - Foreign Key
  - payment_method_id (INT) - Foreign Key
  - transaction_id (VARCHAR(100)) - Unique
  - payment_status (ENUM('pending', 'completed', 'failed', 'refunded'))
  - amount (DECIMAL(10,2)) - Not Null
  - payment_date (TIMESTAMP) - Default CURRENT_TIMESTAMP
  - gateway_response (TEXT)
  - notes (TEXT)

## Relationships Summary

1. **Users (1) → (M) Addresses**: One user can have multiple addresses
2. **Users (1) → (M) Orders**: One user can place multiple orders
3. **Users (1) → (M) Shopping_Cart**: One user can have multiple cart items
4. **Users (1) → (M) Payment_Methods**: One user can have multiple payment methods
5. **Categories (1) → (M) Categories**: Self-referencing for hierarchical categories
6. **Categories (1) → (M) Products**: One category can have multiple products
7. **Brands (1) → (M) Products**: One brand can have multiple products
8. **Products (1) → (M) Product_Variants**: One product can have multiple variants
9. **Products (1) → (1) Inventory**: One-to-one relationship for stock management
10. **Products (1) → (M) Order_Items**: One product can be in multiple order items
11. **Products (1) → (M) Shopping_Cart**: One product can be in multiple carts
12. **Orders (1) → (M) Order_Items**: One order can have multiple items
13. **Orders (1) → (M) Payments**: One order can have multiple payment attempts
14. **Payment_Methods (1) → (M) Payments**: One payment method can be used for multiple payments
15. **Addresses (1) → (M) Orders**: One address can be used for multiple orders (billing/shipping)

## Normalization Features

### First Normal Form (1NF)
- All attributes contain atomic values
- No repeating groups
- Each row is unique

### Second Normal Form (2NF)
- Satisfies 1NF
- No partial dependencies on composite keys
- All non-key attributes are fully dependent on primary keys

### Third Normal Form (3NF)
- Satisfies 2NF
- No transitive dependencies
- All non-key attributes are directly dependent on primary keys only

## Key Design Decisions

1. **Address Normalization**: Separate addresses table allows users to have multiple addresses
2. **Product Variants**: Separated to handle different sizes, colors, etc. efficiently
3. **Historical Data**: Order items store product snapshots to maintain order integrity
4. **Hierarchical Categories**: Self-referencing design for flexible category structures
5. **Payment Flexibility**: Separate payment methods and transactions for better tracking
6. **Inventory Management**: Dedicated table for stock control and warehouse management