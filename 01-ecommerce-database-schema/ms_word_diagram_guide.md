# MS Word Database Relationship Diagram Guide

## How to Create Database Schema Diagrams in Microsoft Word

Your friend likely used one of these methods to create relationship diagrams in MS Word. Here are the step-by-step instructions:

## Method 1: Using SmartArt (Recommended)

### Step 1: Insert SmartArt
1. Open Microsoft Word
2. Go to **Insert** tab
3. Click **SmartArt**
4. Choose **Relationship** category
5. Select **Basic Radial** or **Converging Radial** for entity relationships

### Step 2: Create Entity Boxes
1. In SmartArt, each shape represents a database table
2. Type table names in the shapes
3. Add more shapes by clicking **Add Shape** in SmartArt Tools

### Step 3: Add Table Details
1. Right-click each shape → **Format Shape**
2. Increase shape size to fit table details
3. Add text for table attributes:
   ```
   Users
   ┌─────────────────┐
   │ PK: user_id     │
   │     username    │
   │     email       │
   │     first_name  │
   │     last_name   │
   └─────────────────┘
   ```

## Method 2: Using Shapes and Connectors (Professional)

### Step 1: Enable Drawing Tools
1. Go to **Insert** tab
2. Click **Shapes**
3. Select **Basic Shapes** → **Rectangle**

### Step 2: Create Table Rectangles
1. Draw rectangles for each table
2. Right-click rectangle → **Format Shape**
3. Set **Fill** to light blue or white
4. Set **Line** to black, 1pt weight
5. Arrange tables on left side of page

### Step 3: Add Table Content
1. Right-click rectangle → **Add Text**
2. Type table name at top (bold)
3. List attributes below:
   ```
   Users
   ─────────────
   🔑 user_id (PK)
   📧 email
   👤 username
   📅 date_created
   ```

### Step 4: Add Relationship Lines
1. Go to **Insert** → **Shapes**
2. Select **Lines** → **Connector** types
3. Draw lines between related tables
4. Use different line styles for different relationships:
   - **Solid line** = One-to-Many (1:M)
   - **Dashed line** = One-to-One (1:1)
   - **Double line** = Many-to-Many (M:M)

### Step 5: Add Relationship Labels
1. Insert **Text Box** near each line
2. Add relationship descriptions:
   - "1:M" for one-to-many
   - "1:1" for one-to-one
   - "M:M" for many-to-many

## Method 3: Using Word Tables (Simple)

### Step 1: Create Table Structure
1. Go to **Insert** → **Table**
2. Create a 3-column table for each entity:
   | Field Name | Data Type | Constraints |
   |------------|-----------|-------------|
   | user_id    | INT       | PK, AI      |
   | username   | VARCHAR(50) | UNIQUE    |
   | email      | VARCHAR(100) | UNIQUE   |

### Step 2: Format Tables
1. Select table → **Table Tools** → **Design**
2. Choose a professional table style
3. Make header row bold
4. Add table title above each table

### Step 3: Show Relationships
1. Use **Text Boxes** with arrows
2. Point from Foreign Key to Primary Key
3. Add relationship type labels

## Professional Layout Tips

### Layout Structure
```
┌─────────────────────────────────────────────────────────────┐
│                    Database Schema Title                    │
├─────────────────┬───────────────────────┬─────────────────┤
│    TABLES       │     RELATIONSHIPS     │   CONSTRAINTS   │
│   (Left Side)   │    (Center Screen)    │  (Right Side)   │
│                 │                       │                 │
│ ┌─────────────┐ │         1:M           │ Primary Keys:   │
│ │    Users    │ │    ┌─────────┐       │ • user_id       │
│ │─────────────│ │    │  Lines  │       │ • product_id    │
│ │ PK: user_id │ │────│Connecting│────   │                 │
│ │   username  │ │    │ Tables  │       │ Foreign Keys:   │
│ │   email     │ │    └─────────┘       │ • category_id   │
│ └─────────────┘ │                       │ • brand_id      │
│                 │         1:1           │                 │
│ ┌─────────────┐ │    ┌─────────┐       │ Indexes:        │
│ │  Products   │ │    │Different│       │ • idx_username  │
│ │─────────────│ │────│   Line  │────   │ • idx_email     │
│ │PK:product_id│ │    │ Styles  │       │ • idx_price     │
│ │ product_name│ │    └─────────┘       │                 │
│ │   price     │ │                       │                 │
│ └─────────────┘ │                       │                 │
└─────────────────┴───────────────────────┴─────────────────┘
```

## Color Coding System

### Table Colors
- **Blue Header**: Primary entity tables (Users, Products, Orders)
- **Green Header**: Lookup tables (Categories, Brands)
- **Yellow Header**: Junction tables (Order_Items, Shopping_Cart)
- **Orange Header**: Transaction tables (Payments)

### Relationship Line Colors
- **Black**: Required relationships
- **Blue**: Optional relationships  
- **Red**: Important business rules

## Symbols to Use

### Key Symbols
- 🔑 = Primary Key
- 🔗 = Foreign Key
- ⭐ = Unique Key
- 📋 = Index
- ⚠️ = NOT NULL
- 💰 = Monetary fields
- 📅 = Date/Time fields
- 📧 = Email fields
- 📱 = Phone fields

### Relationship Symbols
- ────● = One side of relationship
- ────∞ = Many side of relationship
- ═══● = One-to-One
- ────○ = Optional relationship

## Step-by-Step Example: Users to Orders Relationship

### Step 1: Create User Table Box
```
┌─────────────────┐
│      Users      │
├─────────────────┤
│ 🔑 user_id (PK) │
│ 📧 email (UK)   │
│ 👤 username     │
│ 👤 first_name   │
│ 👤 last_name    │
│ 📱 phone        │
│ 📅 date_created │
└─────────────────┘
```

### Step 2: Create Orders Table Box
```
┌─────────────────┐
│     Orders      │
├─────────────────┤
│ 🔑 order_id(PK) │
│ 🔗 user_id (FK) │
│ 📋 order_number │
│ 📊 order_status │
│ 💰 total_amount │
│ 📅 order_date   │
└─────────────────┘
```

### Step 3: Draw Relationship Line
```
Users ────────●∞──────── Orders
      │                    │
      │        1:M         │
      │   (One User can    │
      │   have Many Orders)│
```

### Step 4: Add Relationship Text Box
- Position: Between the two tables
- Text: "1:M - One user can place multiple orders"
- Font: Small, italic
- Background: Light yellow

## Advanced Formatting Tips

### Table Formatting
1. **Font**: Use Calibri or Arial, 10-11pt
2. **Header**: Bold, centered, larger font (12pt)
3. **Borders**: 1pt solid lines
4. **Padding**: 2-3pt around text
5. **Alignment**: Left-align field names, center-align headers

### Relationship Line Formatting
1. **Thickness**: 1.5-2pt for main relationships
2. **Style**: Solid for required, dashed for optional
3. **Arrows**: Use connector arrows, not line arrows
4. **Color**: Consistent throughout document

### Page Layout
1. **Orientation**: Landscape for better space
2. **Margins**: Narrow (0.5") for more diagram space
3. **Zoom**: 75-85% to see full diagram
4. **Grid**: Enable gridlines for alignment

## Template Structure

### Document Sections
1. **Title Page**: Database name, date, authors
2. **Table of Contents**: List of all entities
3. **Overview Diagram**: High-level relationships
4. **Detailed Diagrams**: Individual table details
5. **Relationship Matrix**: FK reference table
6. **Index Definitions**: Performance optimization details

### Sample Title Format
```
┌─────────────────────────────────────────┐
│         E-COMMERCE DATABASE             │
│           SCHEMA DIAGRAM                │
│                                         │
│        Entity Relationships            │
│          Version 1.0                    │
│        September 2025                   │
│                                         │
│     Created by: [Your Names]           │
│     Course: Database Systems           │
└─────────────────────────────────────────┘
```

## Quick Reference: Relationship Types

| Symbol | Meaning | Description |
|--------|---------|-------------|
| ●────● | 1:1 | One-to-One |
| ●────∞ | 1:M | One-to-Many |
| ∞────∞ | M:M | Many-to-Many |
| ○────○ | Optional | Both sides optional |
| ●────○ | Mixed | One required, one optional |

This guide should help you create professional database relationship diagrams in MS Word similar to what your friend showed you!