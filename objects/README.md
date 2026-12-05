# HandsMen Threads – Custom Objects and Fields

## 1. HandsMen Customer

API Name: `HandsMen_Customer__c`

Purpose: Stores customer details, contact information, purchase history and loyalty status.

Fields:
- FirstName
- LastName
- FullName
- Email
- Phone
- Total Purchases
- Loyalty Status

## 2. HandsMen Product

API Name: `HandsMen_Product__c`

Purpose: Stores fashion product information and pricing.

Fields:
- Product Name
- Product Price
- Product Category

## 3. HandsMen Order

API Name: `HandsMen_Order__c`

Purpose: Maintains customer orders and order details.

Fields:
- Customer
- Product
- Quantity
- Order Status
- Total Amount

## 4. Inventory

API Name: `Inventory__c`

Purpose: Tracks product stock and warehouse information.

| Field Label | API Name | Data Type |
|---|---|---|
| Inventory Number | Name | Auto Number |
| Product | Product__c | Master-Detail |
| Stock Quantity | Stock_Quantity__c | Number (8,0) |
| Stock Status | Stock_Status__c | Formula (Text) |
| Warehouse | Warehouse__c | Text (100) |

## 5. Marketing Campaign

API Name: `Marketing_Campaign__c`

Purpose: Maintains marketing campaign information.

Fields:
- Campaign Name
- Campaign Number
- Other configured campaign fields

## Relationships

- HandsMen Order is designed to relate to HandsMen Customer.
- HandsMen Order is designed to relate to HandsMen Product.
- Inventory has a Master-Detail relationship with HandsMen Product through Product__c.
