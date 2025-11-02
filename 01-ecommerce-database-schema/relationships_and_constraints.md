# Database Relationships and Constraints Documentation

## Overview
This document provides a detailed explanation of all relationships, constraints, and business rules implemented in the E-Commerce database schema.

## Table Relationships

### 1. Users Table Relationships

#### Users → Addresses (1:M)
- **Relationship**: One user can have multiple addresses
- **Foreign Key**: `Addresses.user_id` → `Users.user_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: When a user is deleted, all their addresses are automatically deleted

#### Users → Orders (1:M)
- **Relationship**: One user can place multiple orders
- **Foreign Key**: `Orders.user_id` → `Users.user_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete a user who has placed orders (data integrity)

#### Users → Shopping_Cart (1:M)
- **Relationship**: One user can have multiple items in their cart
- **Foreign Key**: `Shopping_Cart.user_id` → `Users.user_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: When a user is deleted, their cart is cleared

#### Users → Payment_Methods (1:M)
- **Relationship**: One user can have multiple payment methods
- **Foreign Key**: `Payment_Methods.user_id` → `Users.user_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: When a user is deleted, all their payment methods are removed

### 2. Product Hierarchy Relationships

#### Categories → Categories (1:M Self-Reference)
- **Relationship**: Categories can have parent-child relationships
- **Foreign Key**: `Categories.parent_category_id` → `Categories.category_id`
- **Constraint**: `ON DELETE SET NULL ON UPDATE CASCADE`
- **Business Rule**: If a parent category is deleted, child categories become top-level

#### Categories → Products (1:M)
- **Relationship**: One category can contain multiple products
- **Foreign Key**: `Products.category_id` → `Categories.category_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete a category that contains products

#### Brands → Products (1:M)
- **Relationship**: One brand can have multiple products
- **Foreign Key**: `Products.brand_id` → `Brands.brand_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete a brand that has products

#### Products → Product_Variants (1:M)
- **Relationship**: One product can have multiple variants (size, color, etc.)
- **Foreign Key**: `Product_Variants.product_id` → `Products.product_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: When a product is deleted, all its variants are deleted

#### Products → Inventory (1:1)
- **Relationship**: Each product has exactly one inventory record
- **Foreign Key**: `Inventory.product_id` → `Products.product_id`
- **Constraint**: `UNIQUE, ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: Each product must have inventory tracking

### 3. Order Management Relationships

#### Orders → Order_Items (1:M)
- **Relationship**: One order can contain multiple items
- **Foreign Key**: `Order_Items.order_id` → `Orders.order_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: When an order is deleted, all its items are deleted

#### Products → Order_Items (1:M)
- **Relationship**: One product can appear in multiple orders
- **Foreign Key**: `Order_Items.product_id` → `Products.product_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete a product that has been ordered

#### Product_Variants → Order_Items (1:M)
- **Relationship**: One variant can appear in multiple orders
- **Foreign Key**: `Order_Items.variant_id` → `Product_Variants.variant_id`
- **Constraint**: `ON DELETE SET NULL ON UPDATE CASCADE`
- **Business Rule**: If a variant is deleted, the order item reference is nullified

#### Addresses → Orders (1:M - Billing)
- **Relationship**: One address can be used for multiple orders as billing address
- **Foreign Key**: `Orders.billing_address_id` → `Addresses.address_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete an address used in orders

#### Addresses → Orders (1:M - Shipping)
- **Relationship**: One address can be used for multiple orders as shipping address
- **Foreign Key**: `Orders.shipping_address_id` → `Addresses.address_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete an address used in orders

### 4. Shopping Cart Relationships

#### Products → Shopping_Cart (1:M)
- **Relationship**: One product can be in multiple users' carts
- **Foreign Key**: `Shopping_Cart.product_id` → `Products.product_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: If a product is deleted, it's removed from all carts

#### Product_Variants → Shopping_Cart (1:M)
- **Relationship**: One variant can be in multiple users' carts
- **Foreign Key**: `Shopping_Cart.variant_id` → `Product_Variants.variant_id`
- **Constraint**: `ON DELETE CASCADE ON UPDATE CASCADE`
- **Business Rule**: If a variant is deleted, it's removed from all carts

### 5. Payment Relationships

#### Orders → Payments (1:M)
- **Relationship**: One order can have multiple payment attempts
- **Foreign Key**: `Payments.order_id` → `Orders.order_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete an order with payment records

#### Payment_Methods → Payments (1:M)
- **Relationship**: One payment method can be used for multiple payments
- **Foreign Key**: `Payments.payment_method_id` → `Payment_Methods.payment_method_id`
- **Constraint**: `ON DELETE RESTRICT ON UPDATE CASCADE`
- **Business Rule**: Cannot delete a payment method that has been used

## Data Integrity Constraints

### Primary Key Constraints
All tables have auto-incrementing primary keys:
- Ensures unique identification of each record
- Provides referential integrity foundation
- Enables efficient indexing and relationships

### Foreign Key Constraints
All foreign keys maintain referential integrity:
- Prevents orphaned records
- Ensures data consistency across tables
- Enforces business rules through CASCADE actions

### Unique Constraints
1. **Users.username** - Ensures unique usernames
2. **Users.email** - Ensures unique email addresses
3. **Products.sku** - Ensures unique product SKUs
4. **Orders.order_number** - Ensures unique order numbers
5. **Payments.transaction_id** - Ensures unique transaction IDs
6. **Brands.brand_name** - Ensures unique brand names
7. **Inventory.product_id** - Ensures one inventory record per product
8. **Product_Variants.product_variant** - Ensures unique product-variant combinations
9. **Shopping_Cart.user_product_variant** - Prevents duplicate cart entries

### Check Constraints
1. **Price Validation**: All price fields must be >= 0
2. **Quantity Validation**: All quantity fields must be > 0 for orders, >= 0 for inventory
3. **Date Validation**: Expiry dates must be in the future
4. **Stock Validation**: Inventory levels must be non-negative
5. **Month Validation**: Credit card expiry months must be 1-12

### NOT NULL Constraints
Critical fields that cannot be empty:
- User identification fields (username, email, names)
- Product identification (name, SKU, price)
- Order information (order number, total amount)
- Address components (street, city, state, country)

## Business Rules Implementation

### 1. Address Management
- **Default Address Rule**: Only one default address per user per type (billing/shipping)
- **Implementation**: Database triggers prevent multiple defaults
- **Trigger**: `tr_address_default_check`

### 2. Payment Method Management
- **Default Payment Rule**: Only one default payment method per user
- **Implementation**: Database triggers manage defaults
- **Trigger**: `tr_payment_method_default_check`

### 3. Order Item Pricing
- **Price Calculation**: Total price automatically calculated from quantity × unit price
- **Implementation**: Database triggers maintain consistency
- **Trigger**: `tr_order_items_total_price`

### 4. Inventory Management
- **Stock Tracking**: Inventory automatically decreases with successful orders
- **Low Stock Alerts**: Reorder points trigger when stock falls below minimum levels
- **Implementation**: Application logic with database constraints

### 5. Product Variant Pricing
- **Price Adjustments**: Variants can have price adjustments (positive or negative)
- **Final Price**: Base product price + variant adjustment
- **Implementation**: Application calculates final price using both tables

## Normalization Analysis

### First Normal Form (1NF)
✅ **Achieved**
- All attributes contain atomic values
- No repeating groups or arrays
- Each column contains single values
- Primary keys ensure row uniqueness

### Second Normal Form (2NF)
✅ **Achieved**
- Satisfies 1NF requirements
- No partial dependencies on composite keys
- All non-key attributes fully depend on entire primary key
- Separate tables for related but independent entities

### Third Normal Form (3NF)
✅ **Achieved**
- Satisfies 2NF requirements
- No transitive dependencies
- Non-key attributes depend only on primary keys
- Addresses separated from Users (transitive dependency eliminated)
- Product details separated from Order_Items (historical snapshot approach)

## Indexing Strategy

### Primary Indexes
- All primary keys automatically indexed
- Ensures fast lookups and joins

### Foreign Key Indexes
```sql
-- User-related indexes
INDEX idx_user_id ON Addresses(user_id)
INDEX idx_user_id ON Orders(user_id)
INDEX idx_user_id ON Shopping_Cart(user_id)
INDEX idx_user_id ON Payment_Methods(user_id)

-- Product-related indexes
INDEX idx_category_id ON Products(category_id)
INDEX idx_brand_id ON Products(brand_id)
INDEX idx_product_id ON Product_Variants(product_id)
INDEX idx_product_id ON Inventory(product_id)
INDEX idx_product_id ON Order_Items(product_id)
INDEX idx_product_id ON Shopping_Cart(product_id)

-- Order-related indexes
INDEX idx_order_id ON Order_Items(order_id)
INDEX idx_order_id ON Payments(order_id)
```

### Business Logic Indexes
```sql
-- Search and filtering
INDEX idx_product_name ON Products(product_name)
INDEX idx_brand_name ON Brands(brand_name)
INDEX idx_category_name ON Categories(category_name)
INDEX idx_order_number ON Orders(order_number)

-- Status and activity filters
INDEX idx_is_active ON Products(is_active)
INDEX idx_is_active ON Categories(is_active)
INDEX idx_is_active ON Brands(is_active)
INDEX idx_order_status ON Orders(order_status)
INDEX idx_payment_status ON Payments(payment_status)

-- Date-based queries
INDEX idx_order_date ON Orders(order_date)
INDEX idx_payment_date ON Payments(payment_date)
INDEX idx_date_created ON Users(date_created)

-- Composite indexes for common queries
INDEX idx_products_price_range ON Products(price, is_active)
INDEX idx_orders_date_status ON Orders(order_date, order_status)
INDEX idx_inventory_low_stock ON Inventory(quantity_in_stock, minimum_stock_level)
```

## Performance Considerations

### Query Optimization
1. **Join Performance**: Foreign key indexes enable efficient joins
2. **Range Queries**: Composite indexes support price and date range queries
3. **Status Filtering**: Dedicated indexes for frequently filtered status fields
4. **Text Search**: Indexes on name fields for search functionality

### Storage Optimization
1. **Data Types**: Appropriate data types minimize storage
2. **VARCHAR Sizing**: Realistic field lengths prevent waste
3. **DECIMAL Precision**: Precise decimal places for monetary values
4. **ENUM Usage**: Predefined status values save space

### Maintenance Strategy
1. **Regular Statistics Updates**: Keep query optimizer informed
2. **Index Monitoring**: Track index usage and performance
3. **Archival Strategy**: Plan for historical data management
4. **Backup Strategy**: Regular backups with point-in-time recovery

## Security Considerations

### Data Protection
1. **Password Hashing**: Passwords stored as secure hashes
2. **Personal Data**: Address and payment info encrypted at application level
3. **Access Control**: User types enable role-based access
4. **Audit Trail**: Timestamps track data creation and modification

### Data Integrity
1. **Cascading Deletes**: Carefully designed to prevent data loss
2. **Referential Integrity**: Foreign keys prevent orphaned records
3. **Transaction Safety**: Related operations grouped in transactions
4. **Constraint Validation**: Database-level validation prevents invalid data

This comprehensive schema provides a solid foundation for an e-commerce system with proper normalization, relationships, and constraints ensuring data integrity and performance.