# ERD Diagram Code for Online Tools

## 1. dbdiagram.io Code (DBML Format)
**Website**: https://dbdiagram.io/
**Instructions**: Copy the code below, go to dbdiagram.io, paste it, and click "Submit"

```dbml
// E-Commerce Database Schema
// Use at: https://dbdiagram.io/

Table Users {
  user_id integer [primary key, increment]
  username varchar(50) [unique, not null]
  email varchar(100) [unique, not null] 
  password_hash varchar(255) [not null]
  first_name varchar(50) [not null]
  last_name varchar(50) [not null]
  phone varchar(15)
  date_created timestamp [default: `CURRENT_TIMESTAMP`]
  last_login timestamp
  is_active boolean [default: true]
  user_type varchar(20) [default: 'customer']
  
  Note: 'Customer and admin user information'
}

Table Addresses {
  address_id integer [primary key, increment]
  user_id integer [not null, ref: > Users.user_id]
  address_type varchar(20) [not null]
  street_address varchar(255) [not null]
  city varchar(100) [not null]
  state varchar(100) [not null]
  postal_code varchar(20) [not null]
  country varchar(100) [not null]
  is_default boolean [default: false]
  
  Note: 'User billing and shipping addresses'
}

Table Categories {
  category_id integer [primary key, increment]
  category_name varchar(100) [not null]
  description text
  parent_category_id integer [ref: > Categories.category_id]
  is_active boolean [default: true]
  sort_order integer [default: 0]
  
  Note: 'Hierarchical product categories'
}

Table Brands {
  brand_id integer [primary key, increment]
  brand_name varchar(100) [unique, not null]
  description text
  website_url varchar(255)
  logo_url varchar(255)
  is_active boolean [default: true]
  
  Note: 'Product brands and manufacturers'
}

Table Products {
  product_id integer [primary key, increment]
  product_name varchar(255) [not null]
  description text
  category_id integer [not null, ref: > Categories.category_id]
  brand_id integer [not null, ref: > Brands.brand_id]
  sku varchar(100) [unique, not null]
  price decimal(10,2) [not null]
  cost_price decimal(10,2)
  weight decimal(8,2)
  dimensions varchar(100)
  is_active boolean [default: true]
  date_created timestamp [default: `CURRENT_TIMESTAMP`]
  date_modified timestamp [default: `CURRENT_TIMESTAMP`]
  
  Note: 'Main product catalog'
}

Table Product_Variants {
  variant_id integer [primary key, increment]
  product_id integer [not null, ref: > Products.product_id]
  variant_name varchar(100) [not null]
  variant_value varchar(100) [not null]
  price_adjustment decimal(10,2) [default: 0.00]
  stock_quantity integer [default: 0]
  sku_suffix varchar(50)
  
  Note: 'Product variations (size, color, etc.)'
}

Table Inventory {
  inventory_id integer [primary key, increment]
  product_id integer [unique, not null, ref: - Products.product_id]
  quantity_in_stock integer [not null, default: 0]
  minimum_stock_level integer [default: 0]
  maximum_stock_level integer
  reorder_point integer [default: 0]
  last_updated timestamp [default: `CURRENT_TIMESTAMP`]
  warehouse_location varchar(100)
  
  Note: 'Product stock management'
}

Table Payment_Methods {
  payment_method_id integer [primary key, increment]
  user_id integer [not null, ref: > Users.user_id]
  method_type varchar(20) [not null]
  card_last_four varchar(4)
  expiry_month integer
  expiry_year integer
  cardholder_name varchar(100)
  is_default boolean [default: false]
  is_active boolean [default: true]
  date_added timestamp [default: `CURRENT_TIMESTAMP`]
  
  Note: 'Customer payment methods'
}

Table Orders {
  order_id integer [primary key, increment]
  user_id integer [not null, ref: > Users.user_id]
  order_number varchar(50) [unique, not null]
  order_status varchar(20) [default: 'pending']
  total_amount decimal(10,2) [not null]
  tax_amount decimal(10,2) [default: 0.00]
  shipping_amount decimal(10,2) [default: 0.00]
  discount_amount decimal(10,2) [default: 0.00]
  billing_address_id integer [not null, ref: > Addresses.address_id]
  shipping_address_id integer [not null, ref: > Addresses.address_id]
  order_date timestamp [default: `CURRENT_TIMESTAMP`]
  shipped_date timestamp
  delivery_date timestamp
  notes text
  
  Note: 'Customer orders'
}

Table Order_Items {
  order_item_id integer [primary key, increment]
  order_id integer [not null, ref: > Orders.order_id]
  product_id integer [not null, ref: > Products.product_id]
  variant_id integer [ref: > Product_Variants.variant_id]
  quantity integer [not null]
  unit_price decimal(10,2) [not null]
  total_price decimal(10,2) [not null]
  product_name_snapshot varchar(255) [not null]
  product_sku_snapshot varchar(100) [not null]
  
  Note: 'Individual items within orders'
}

Table Shopping_Cart {
  cart_id integer [primary key, increment]
  user_id integer [not null, ref: > Users.user_id]
  product_id integer [not null, ref: > Products.product_id]
  variant_id integer [ref: > Product_Variants.variant_id]
  quantity integer [not null]
  date_added timestamp [default: `CURRENT_TIMESTAMP`]
  date_modified timestamp [default: `CURRENT_TIMESTAMP`]
  
  Note: 'User shopping cart items'
}

Table Payments {
  payment_id integer [primary key, increment]
  order_id integer [not null, ref: > Orders.order_id]
  payment_method_id integer [not null, ref: > Payment_Methods.payment_method_id]
  transaction_id varchar(100) [unique]
  payment_status varchar(20) [default: 'pending']
  amount decimal(10,2) [not null]
  payment_date timestamp [default: `CURRENT_TIMESTAMP`]
  gateway_response text
  notes text
  
  Note: 'Payment transactions and records'
}
```

## 2. Mermaid ER Diagram Code
**Website**: https://mermaid.live/ or GitHub/GitLab
**Instructions**: Copy the code below and paste it into Mermaid Live Editor

```mermaid
erDiagram
    Users {
        int user_id PK
        string username UK
        string email UK
        string password_hash
        string first_name
        string last_name
        string phone
        timestamp date_created
        timestamp last_login
        boolean is_active
        string user_type
    }
    
    Addresses {
        int address_id PK
        int user_id FK
        string address_type
        string street_address
        string city
        string state
        string postal_code
        string country
        boolean is_default
    }
    
    Categories {
        int category_id PK
        string category_name
        text description
        int parent_category_id FK
        boolean is_active
        int sort_order
    }
    
    Brands {
        int brand_id PK
        string brand_name UK
        text description
        string website_url
        string logo_url
        boolean is_active
    }
    
    Products {
        int product_id PK
        string product_name
        text description
        int category_id FK
        int brand_id FK
        string sku UK
        decimal price
        decimal cost_price
        decimal weight
        string dimensions
        boolean is_active
        timestamp date_created
        timestamp date_modified
    }
    
    Product_Variants {
        int variant_id PK
        int product_id FK
        string variant_name
        string variant_value
        decimal price_adjustment
        int stock_quantity
        string sku_suffix
    }
    
    Inventory {
        int inventory_id PK
        int product_id FK
        int quantity_in_stock
        int minimum_stock_level
        int maximum_stock_level
        int reorder_point
        timestamp last_updated
        string warehouse_location
    }
    
    Payment_Methods {
        int payment_method_id PK
        int user_id FK
        string method_type
        string card_last_four
        int expiry_month
        int expiry_year
        string cardholder_name
        boolean is_default
        boolean is_active
        timestamp date_added
    }
    
    Orders {
        int order_id PK
        int user_id FK
        string order_number UK
        string order_status
        decimal total_amount
        decimal tax_amount
        decimal shipping_amount
        decimal discount_amount
        int billing_address_id FK
        int shipping_address_id FK
        timestamp order_date
        timestamp shipped_date
        timestamp delivery_date
        text notes
    }
    
    Order_Items {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int variant_id FK
        int quantity
        decimal unit_price
        decimal total_price
        string product_name_snapshot
        string product_sku_snapshot
    }
    
    Shopping_Cart {
        int cart_id PK
        int user_id FK
        int product_id FK
        int variant_id FK
        int quantity
        timestamp date_added
        timestamp date_modified
    }
    
    Payments {
        int payment_id PK
        int order_id FK
        int payment_method_id FK
        string transaction_id UK
        string payment_status
        decimal amount
        timestamp payment_date
        text gateway_response
        text notes
    }
    
    %% Relationships
    Users ||--o{ Addresses : has
    Users ||--o{ Orders : places
    Users ||--o{ Shopping_Cart : maintains
    Users ||--o{ Payment_Methods : owns
    
    Categories ||--o{ Categories : contains
    Categories ||--o{ Products : categorizes
    Brands ||--o{ Products : manufactures
    
    Products ||--o{ Product_Variants : has
    Products ||--|| Inventory : tracked_by
    Products ||--o{ Order_Items : appears_in
    Products ||--o{ Shopping_Cart : added_to
    
    Product_Variants ||--o{ Order_Items : selected_in
    Product_Variants ||--o{ Shopping_Cart : chosen_for
    
    Addresses ||--o{ Orders : billing_address
    Addresses ||--o{ Orders : shipping_address
    
    Orders ||--o{ Order_Items : contains
    Orders ||--o{ Payments : paid_by
    
    Payment_Methods ||--o{ Payments : used_for
```

## 3. Draw.io (diagrams.net) Instructions
**Website**: https://app.diagrams.net/
**Instructions**: 

1. Go to https://app.diagrams.net/
2. Create new diagram → "Entity Relationship"
3. Use the provided table structures below to manually create the diagram
4. Drag "Entity" shapes for each table
5. Add relationships using "Relationship" connectors

### Table Structure for Draw.io:

**Users Table:**
- user_id (PK)
- username (UK)
- email (UK)
- password_hash
- first_name, last_name, phone
- date_created, last_login
- is_active, user_type

**Products Table:**
- product_id (PK)
- product_name, description
- category_id (FK), brand_id (FK)
- sku (UK), price, cost_price
- weight, dimensions
- is_active, date_created, date_modified

[Continue with other tables...]

## 4. Lucidchart Instructions
**Website**: https://www.lucidchart.com/
**Instructions**:

1. Sign up for free account at Lucidchart
2. Create new document → "Entity Relationship Diagram"
3. Use "ERD" shape library
4. Create entities for each of the 12 tables
5. Add relationships between tables

## 5. QuickDBD Code
**Website**: https://www.quickdatabasediagrams.com/
**Instructions**: Copy the code below and paste it into QuickDBD

```
Users
-
user_id PK int
username string UK
email string UK
password_hash string
first_name string
last_name string
phone string
date_created timestamp
last_login timestamp
is_active boolean
user_type string

Addresses
-
address_id PK int
user_id int FK >- Users.user_id
address_type string
street_address string
city string
state string
postal_code string
country string
is_default boolean

Categories
-
category_id PK int
category_name string
description text
parent_category_id int FK >- Categories.category_id
is_active boolean
sort_order int

Brands
-
brand_id PK int
brand_name string UK
description text
website_url string
logo_url string
is_active boolean

Products
-
product_id PK int
product_name string
description text
category_id int FK >- Categories.category_id
brand_id int FK >- Brands.brand_id
sku string UK
price decimal
cost_price decimal
weight decimal
dimensions string
is_active boolean
date_created timestamp
date_modified timestamp

Product_Variants
-
variant_id PK int
product_id int FK >- Products.product_id
variant_name string
variant_value string
price_adjustment decimal
stock_quantity int
sku_suffix string

Inventory
-
inventory_id PK int
product_id int FK -- Products.product_id
quantity_in_stock int
minimum_stock_level int
maximum_stock_level int
reorder_point int
last_updated timestamp
warehouse_location string

Payment_Methods
-
payment_method_id PK int
user_id int FK >- Users.user_id
method_type string
card_last_four string
expiry_month int
expiry_year int
cardholder_name string
is_default boolean
is_active boolean
date_added timestamp

Orders
-
order_id PK int
user_id int FK >- Users.user_id
order_number string UK
order_status string
total_amount decimal
tax_amount decimal
shipping_amount decimal
discount_amount decimal
billing_address_id int FK >- Addresses.address_id
shipping_address_id int FK >- Addresses.address_id
order_date timestamp
shipped_date timestamp
delivery_date timestamp
notes text

Order_Items
-
order_item_id PK int
order_id int FK >- Orders.order_id
product_id int FK >- Products.product_id
variant_id int FK >- Product_Variants.variant_id
quantity int
unit_price decimal
total_price decimal
product_name_snapshot string
product_sku_snapshot string

Shopping_Cart
-
cart_id PK int
user_id int FK >- Users.user_id
product_id int FK >- Products.product_id
variant_id int FK >- Product_Variants.variant_id
quantity int
date_added timestamp
date_modified timestamp

Payments
-
payment_id PK int
order_id int FK >- Orders.order_id
payment_method_id int FK >- Payment_Methods.payment_method_id
transaction_id string UK
payment_status string
amount decimal
payment_date timestamp
gateway_response text
notes text
```

## Recommended Order of Tools:
1. **dbdiagram.io** - Best for quick, professional ERDs
2. **Mermaid** - Great for GitHub/documentation
3. **QuickDBD** - Simple and fast
4. **Draw.io** - Most customization options
5. **Lucidchart** - Enterprise features (paid)