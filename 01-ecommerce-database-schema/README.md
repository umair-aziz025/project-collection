# E-Commerce Database Schema# E-Commerce Database Schema Project



![Database](https://img.shields.io/badge/Database-SQLite-blue)## Project Overview

![Normalization](https://img.shields.io/badge/Normalization-3NF-green)This project contains a comprehensive database schema for an e-commerce system, designed as a semester project with 12 normalized entities, proper relationships, and complete documentation.

![Tables](https://img.shields.io/badge/Tables-12-orange)

## Project Structure

A comprehensive, normalized database schema for an E-Commerce system with 12 entities, designed following database normalization principles up to 3NF (Third Normal Form).

### 📁 Files Included

## 📋 Table of Contents

- [Overview](#overview)1. **`schema_documentation.md`** - Main schema documentation with all 12 entities

- [Features](#features)2. **`er_diagram.md`** - Visual Entity-Relationship diagram and relationships

- [Database Structure](#database-structure)3. **`create_tables.sql`** - Complete SQL DDL script to create all tables

- [Installation](#installation)4. **`sample_data.sql`** - Sample data for testing and demonstration

- [Usage](#usage)5. **`relationships_and_constraints.md`** - Detailed relationships and constraints documentation

- [ERD Diagrams](#erd-diagrams)6. **`README.md`** - This file (project overview)

- [Technologies Used](#technologies-used)

## Database Entities (12 Total)

## 🎯 Overview

### Core Entities

This project contains a fully normalized database schema for an e-commerce platform, complete with:1. **Users** - Customer and admin user information

- 12 interconnected entities2. **Addresses** - User billing and shipping addresses

- 15 different relationships3. **Categories** - Hierarchical product categories

- Sample data for testing4. **Brands** - Product manufacturers and brands

- Multiple ERD diagram formats5. **Products** - Main product catalog

- Comprehensive documentation6. **Product_Variants** - Product variations (size, color, etc.)

7. **Inventory** - Stock management and warehouse locations

## ✨ Features

### Transaction Entities

- **🗂️ 12 Normalized Tables**: Users, Addresses, Categories, Brands, Products, Product_Variants, Inventory, Payment_Methods, Orders, Order_Items, Shopping_Cart, Payments8. **Orders** - Customer purchase orders

- **🔗 Proper Relationships**: Foreign keys with appropriate CASCADE actions9. **Order_Items** - Individual items within orders

- **📊 3NF Compliance**: Fully normalized to Third Normal Form10. **Shopping_Cart** - User shopping cart management

- **🔒 Data Integrity**: CHECK constraints, UNIQUE constraints, NOT NULL requirements11. **Payment_Methods** - Customer payment information

- **⚡ Performance Optimized**: Strategic indexing on key fields12. **Payments** - Payment transactions and records

- **📈 Database Views**: Pre-built views for common queries

- **🧪 Sample Data**: Realistic test data included## Key Features



## 🗄️ Database Structure### ✅ Normalization

- **1NF**: All attributes are atomic with no repeating groups

### Core Entities- **2NF**: No partial dependencies on composite keys

1. **Users** - Customer and admin user information- **3NF**: No transitive dependencies

2. **Addresses** - User billing and shipping addresses

3. **Categories** - Hierarchical product categories### ✅ Relationships

4. **Brands** - Product manufacturers- **15 different relationships** between entities

5. **Products** - Main product catalog- **Proper foreign key constraints** with appropriate CASCADE actions

6. **Product_Variants** - Product variations (size, color, etc.)- **Self-referencing relationship** in Categories for hierarchy

7. **Inventory** - Stock management

### ✅ Data Integrity

### Transaction Entities- **Primary keys** in all tables with auto-increment

8. **Orders** - Customer orders- **Foreign key constraints** ensuring referential integrity

9. **Order_Items** - Order line items- **Check constraints** for data validation (prices ≥ 0, quantities > 0)

10. **Shopping_Cart** - User shopping carts- **Unique constraints** for business rules

11. **Payment_Methods** - Customer payment information- **NOT NULL constraints** for critical fields

12. **Payments** - Payment transactions

### ✅ Performance Optimization

## 🚀 Installation- **Strategic indexing** on foreign keys and frequently queried fields

- **Composite indexes** for complex queries

### Prerequisites- **Database views** for common query patterns

- SQLite 3.x or MySQL 8.x

- (Optional) Python 3.x for running scripts### ✅ Business Logic

- **Database triggers** for automatic calculations and data consistency

### Setup- **Hierarchical categories** with parent-child relationships

- **Product variants** with price adjustments

1. **Clone the repository**- **Historical data preservation** in Order_Items

```bash

git clone https://github.com/umair-aziz025/ecommerce-database-schema.git## Database Schema Highlights

cd ecommerce-database-schema

```### User Management

- Multi-address support per user

2. **Create the database (SQLite)**- User types (customer/admin)

```bash- Secure password storage

sqlite3 ecommerce.db < create_tables_sqlite.sql

```### Product Catalog

- Hierarchical categories

3. **Load sample data**- Brand management

```bash- Product variants (size, color, etc.)

sqlite3 ecommerce.db < sample_data_sqlite.sql- Real-time inventory tracking

```

### Order Processing

## 📖 Usage- Complete order lifecycle management

- Multiple payment attempts per order

### Querying the Database- Address management for billing/shipping

- Historical data preservation

**Get all users:**

```sql### Shopping Experience

SELECT * FROM Users;- Persistent shopping cart

```- Multiple payment methods per user

- Product search and filtering capabilities

**Get products with category and brand info:**

```sql## Getting Started

SELECT * FROM v_product_details;

```### 1. Database Setup

```sql

**Check low stock items:**-- Run the DDL script to create all tables

```sqlsource create_tables.sql;

SELECT p.product_name, i.quantity_in_stock, i.minimum_stock_level```

FROM Products p 

JOIN Inventory i ON p.product_id = i.product_id ### 2. Load Sample Data

WHERE i.quantity_in_stock <= i.minimum_stock_level;```sql

```-- Load sample data for testing

source sample_data.sql;

**Get order summary:**```

```sql

SELECT * FROM v_order_summary ### 3. Verify Setup

ORDER BY order_date DESC;```sql

```-- Check table creation

SHOW TABLES;

### Verify Installation

-- Verify sample data

```bashSELECT COUNT(*) FROM Users;

sqlite3 ecommerce.db "SELECT COUNT(*) FROM Users;"SELECT COUNT(*) FROM Products;

```SELECT COUNT(*) FROM Orders;

```

## 🎨 ERD Diagrams

## Sample Queries

This project includes ERD diagram code for multiple platforms:

### Business Intelligence Queries

### Online Tools```sql

- **[dbdiagram.io](https://dbdiagram.io/)** - DBML format (Recommended ⭐)-- Top selling products

- **[Mermaid Live](https://mermaid.live/)** - Mermaid formatSELECT p.product_name, SUM(oi.quantity) as total_sold

- **[QuickDBD](https://www.quickdatabasediagrams.com/)** - Quick formatFROM Products p

- **[Draw.io](https://app.diagrams.net/)** - Visual editorJOIN Order_Items oi ON p.product_id = oi.product_id

- **[Lucidchart](https://www.lucidchart.com/)** - Professional diagramsJOIN Orders o ON oi.order_id = o.order_id

WHERE o.order_status = 'delivered'

See `erd_diagram_codes.md` for copy-paste ready code for each platform!GROUP BY p.product_id

ORDER BY total_sold DESC;

## 📁 Files Included

-- Revenue by category

| File | Description |SELECT c.category_name, SUM(oi.total_price) as revenue

|------|-------------|FROM Categories c

| `create_tables.sql` | MySQL/PostgreSQL DDL script |JOIN Products p ON c.category_id = p.category_id

| `create_tables_sqlite.sql` | SQLite DDL script |JOIN Order_Items oi ON p.product_id = oi.product_id

| `sample_data_sqlite.sql` | Sample data for testing |JOIN Orders o ON oi.order_id = o.order_id

| `schema_documentation.md` | Complete schema documentation |WHERE o.order_status = 'delivered'

| `er_diagram.md` | ASCII ERD diagram |GROUP BY c.category_id;

| `erd_diagram_codes.md` | ERD codes for online tools |

| `relationships_and_constraints.md` | Detailed relationships |-- Low stock alerts

| `ms_word_diagram_guide.md` | MS Word diagram tutorial |SELECT p.product_name, i.quantity_in_stock, i.minimum_stock_level

FROM Products p

## 🛠️ Technologies UsedJOIN Inventory i ON p.product_id = i.product_id

WHERE i.quantity_in_stock <= i.minimum_stock_level;

- **Database**: SQLite / MySQL```

- **Documentation**: Markdown

- **Diagrams**: DBML, Mermaid, ASCII## Technical Specifications

- **Normalization**: 3NF

### Database Compatibility

## 📊 Database Statistics- **MySQL 8.0+** (Primary target)

- **PostgreSQL 13+** (With minor syntax adjustments)

- **Total Entities**: 12- **MariaDB 10.5+** (Full compatibility)

- **Total Relationships**: 15

- **Indexes**: 40+### Performance Features

- **Views**: 3- **40+ indexes** for optimal query performance

- **Triggers**: 6- **Database views** for complex queries

- **Sample Records**: 50+- **Triggers** for automatic data management

- **Constraints** for data integrity

## 🎓 Academic Context

### Security Features

This schema was created as a semester database project demonstrating:- **Password hashing** with secure algorithms

- ✅ Database design principles- **Role-based access** through user types

- ✅ Normalization techniques (1NF, 2NF, 3NF)- **Data validation** at database level

- ✅ Relationship modeling- **Audit trails** with timestamps

- ✅ Constraint implementation

- ✅ Performance optimization## Project Requirements Met



## 📝 License✅ **10+ Entities**: 12 entities implemented  

✅ **Proper Schema**: Following Chapter 4, Slide 11 format  

This project is open source and available for educational purposes.✅ **Normalization**: 3NF compliance achieved  

✅ **Primary Keys**: All tables have appropriate primary keys  

## 👤 Author✅ **Foreign Keys**: 15 relationships with proper foreign keys  

✅ **Attributes**: Comprehensive attribute definitions  

**Umair Aziz**✅ **Documentation**: Complete technical documentation  

- GitHub: [@umair-aziz025](https://github.com/umair-aziz025)

## Future Enhancements

## 🤝 Contributing

### Potential Additions

Contributions, issues, and feature requests are welcome!1. **Product Reviews** - Customer rating and review system

2. **Wishlists** - User product wishlists

## ⭐ Show your support3. **Coupons/Discounts** - Promotional code system

4. **Shipping Methods** - Multiple shipping options

Give a ⭐️ if this project helped you!5. **Order Tracking** - Detailed shipment tracking

6. **Product Images** - Image management system

---7. **Notifications** - User notification system

8. **Analytics** - Detailed reporting tables

**Note**: This is a academic/learning project. For production use, consider additional security measures, encryption, and specific platform optimizations.
## Academic Context

This database schema was created as a semester project demonstrating:
- Database design principles
- Normalization techniques
- Relationship modeling
- Constraint implementation
- Performance optimization
- Documentation standards

The schema serves as a foundation for understanding enterprise-level database design and can be extended for real-world e-commerce applications.

---
**Project Completed**: September 2025  
**Course**: Database Systems  
**Schema Type**: E-Commerce Platform  
**Total Entities**: 12  
**Normalization Level**: 3NF