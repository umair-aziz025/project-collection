# Entity-Relationship Diagram

## E-Commerce Database ER Diagram

```
                    ┌─────────────────┐
                    │     BRANDS      │
                    │─────────────────│
                    │ PK: brand_id    │
                    │     brand_name  │
                    │     description │
                    │     website_url │
                    │     logo_url    │
                    │     is_active   │
                    └─────────────────┘
                            │
                            │ 1:M
                            ▼
    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
    │   CATEGORIES    │    │    PRODUCTS     │    │   INVENTORY     │
    │─────────────────│    │─────────────────│    │─────────────────│
    │ PK: category_id │◄───│ PK: product_id  │───►│ PK: inventory_id│
    │     category_name│1:M │ FK: category_id │1:1 │ FK: product_id  │
    │     description │    │ FK: brand_id    │    │     quantity... │
    │ FK: parent_cat..│    │     product_name│    │     min_stock   │
    │     is_active   │    │     description │    │     max_stock   │
    │     sort_order  │    │     sku         │    │     reorder_pt  │
    └─────────────────┘    │     price       │    │     last_updated│
            │              │     cost_price  │    │     warehouse...|
            │ Self         │     weight      │    └─────────────────┘
            │ Reference    │     dimensions  │
            └──────────────┤     is_active   │
                          │     date_created│
                          │     date_modified│
                          └─────────────────┘
                                  │
                                  │ 1:M
                                  ▼
                          ┌─────────────────┐
                          │ PRODUCT_VARIANTS│
                          │─────────────────│
                          │ PK: variant_id  │
                          │ FK: product_id  │
                          │     variant_name│
                          │     variant_value│
                          │     price_adj.. │
                          │     stock_qty   │
                          │     sku_suffix  │
                          └─────────────────┘


┌─────────────────┐                    ┌─────────────────┐
│      USERS      │                    │    ADDRESSES    │
│─────────────────│                    │─────────────────│
│ PK: user_id     │───────────────────►│ PK: address_id  │
│     username    │ 1:M                │ FK: user_id     │
│     email       │                    │     address_type│
│     password... │                    │     street_addr │
│     first_name  │                    │     city        │
│     last_name   │                    │     state       │
│     phone       │                    │     postal_code │
│     date_created│                    │     country     │
│     last_login  │                    │     is_default  │
│     is_active   │                    └─────────────────┘
│     user_type   │
└─────────────────┘
        │
        │ 1:M
        ▼
┌─────────────────┐              ┌─────────────────┐
│ PAYMENT_METHODS │              │ SHOPPING_CART   │
│─────────────────│              │─────────────────│
│ PK: payment_m..id│              │ PK: cart_id     │
│ FK: user_id     │              │ FK: user_id     │◄────────┐
│     method_type │              │ FK: product_id  │         │
│     card_last...|              │ FK: variant_id  │         │ 1:M
│     expiry_month│              │     quantity    │         │
│     expiry_year │              │     date_added  │         │
│     cardholder..│              │     date_modified│        │
│     is_default  │              └─────────────────┘         │
│     is_active   │                                          │
│     date_added  │                                          │
└─────────────────┘                                          │
        │                                                    │
        │ 1:M                                                │
        ▼                                                    │
┌─────────────────┐                                          │
│    PAYMENTS     │              ┌─────────────────┐         │
│─────────────────│              │     ORDERS      │─────────┘
│ PK: payment_id  │              │─────────────────│
│ FK: order_id    │◄─────────────│ PK: order_id    │
│ FK: payment_m..id│         1:M │ FK: user_id     │
│     transaction_id│             │ FK: billing_addr│◄────────┐
│     payment_status│             │ FK: shipping_addr│        │
│     amount      │              │     order_number│         │ M:1
│     payment_date│              │     order_status│         │
│     gateway_resp│              │     total_amount│         │
│     notes       │              │     tax_amount  │         │
└─────────────────┘              │     shipping_amt│         │
                                │     discount_amt│         │
                                │     order_date  │         │
                                │     shipped_date│         │
                                │     delivery_date│        │
                                │     notes       │         │
                                └─────────────────┘         │
                                        │                   │
                                        │ 1:M               │
                                        ▼                   │
                                ┌─────────────────┐         │
                                │   ORDER_ITEMS   │         │
                                │─────────────────│         │
                                │ PK: order_item_id│        │
                                │ FK: order_id    │         │
                                │ FK: product_id  │         │
                                │ FK: variant_id  │         │
                                │     quantity    │         │
                                │     unit_price  │         │
                                │     total_price │         │
                                │     product_name│         │
                                │     product_sku │         │
                                └─────────────────┘         │
                                                            │
                          ┌─────────────────────────────────┘
                          │
                          ▼
                  ┌─────────────────┐
                  │    ADDRESSES    │
                  │─────────────────│
                  │ PK: address_id  │
                  │ FK: user_id     │
                  │     address_type│
                  │     street_addr │
                  │     city        │
                  │     state       │
                  │     postal_code │
                  │     country     │
                  │     is_default  │
                  └─────────────────┘
```

## Relationship Types

### One-to-Many (1:M) Relationships
1. **Users → Addresses**: One user can have multiple addresses
2. **Users → Orders**: One user can place multiple orders  
3. **Users → Shopping_Cart**: One user can have multiple cart items
4. **Users → Payment_Methods**: One user can have multiple payment methods
5. **Categories → Products**: One category can contain multiple products
6. **Categories → Categories**: Parent-child category hierarchy
7. **Brands → Products**: One brand can have multiple products
8. **Products → Product_Variants**: One product can have multiple variants
9. **Products → Order_Items**: One product can appear in multiple orders
10. **Products → Shopping_Cart**: One product can be in multiple carts
11. **Orders → Order_Items**: One order can contain multiple items
12. **Orders → Payments**: One order can have multiple payment attempts
13. **Payment_Methods → Payments**: One payment method can be used multiple times

### One-to-One (1:1) Relationships
1. **Products → Inventory**: Each product has one inventory record

### Many-to-One (M:1) Relationships
1. **Orders → Addresses**: Multiple orders can use the same billing/shipping address

## Cardinality Notation
- **1:M** = One-to-Many
- **1:1** = One-to-One  
- **M:1** = Many-to-One
- **PK** = Primary Key
- **FK** = Foreign Key