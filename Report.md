# Project 2: Online Sales Analysis

## 1. ASK
### **Background :** 
This dataset is designed for analyzing various aspects of e-commerce or retail operations. It provides insights into sales trends, customer purchase behavior, and order management. The dataset can be used to assess the impact of discounts, payment methods, and shipment providers on sales performance and customer satisfaction. Additionally, it aids in evaluating sales performance, customer purchasing patterns, and operational efficiency. It helps in optimizing inventory by examining product demand and improving customer satisfaction through enhanced shipping and return handling.

### **Questions :**
1. What are the sales trends over time, and do they reveal any seasonal patterns or growth opportunities?
2. How popular are different product categories across various regions?
3. What impact do different payment methods have on sales volume or revenue?
4. Which products are top-selling within each category, and how can this information be used to optimize inventory and marketing strategies?
5. How do specific products or categories perform in different regions, and how can marketing campaigns be tailored based on this evaluation?

### **Objectives :**
To analyse sales performance to optimize inventory, marketing, and identify growth opportunities.

## 2. PREPARE
**Dataset :** `online_sales_dataset.csv`

### **Data Source:**
[Online Sales Dataset](https://www.kaggle.com/datasets/yusufdelikkaya/online-sales-dataset)

**License:**  [CC0: Public Domain](https://creativecommons.org/publicdomain/zero/1.0/)

**Data Structure:** 
- Key variables:
  - InvoiceNo: A unique identifier for each sales transaction (invoice).
  - StockCode: The code representing the product’s stock-keeping unit (SKU).
  - Description: A brief description of the product.
  - Quantity: The number of units sold in the transaction.
  - InvoiceDate: The date and time when the sale was recorded.
  - UnitPrice: The price per unit of the product in the transaction currency.
  - CustomerID: A unique identifier for each customer.
  - Country: The customer’s country.
  - Discount: The discount applied to the transaction, if any.
  - PaymentMethod: The payment method used (e.g., PayPal, Bank Transfer).
  - ShippingCost: The cost of shipping for the transaction.
  - Category: The category to which the product belongs (e.g., Electronics, Apparel).
  - SalesChannel: The channel through which the sale was made (e.g., Online, In-store).
  - ReturnStatus: Indicates whether the item was returned.
  - ShipmentProvider: The provider responsible for delivering the order (e.g., UPS, FedEx).
  - WarehouseLocation: The warehouse location from which the order was fulfilled.
  - OrderPriority: The priority level of the order (e.g., High, Medium, Low).

- datatype: text, date time, number

## 3. PROCESS
**Data Cleaning Steps:**
1. Convert column "Unit Price", "Disocunt" and "ShippingCost" into "Currency" data type, and round up them into 2 decimal places.
2. The 996 records (2%) appears to be a refund/return (the "Quantity" is negative, while the "UnitPrice" is positive). These records are moved into "refund/return" sheet.
3. There are 1,493 records (3%) contained both negative quantity and negative unit price values. This combination is not consistent with standard sales or return transactions and may indicate data entry or integration errors. These records are considered as "dirty data" and will be removed (see "removed" sheet).
4. Add column "TotalRevenue" to calculate the revenue, and add column "Year" and "Month" for analysis later.

**Total 47,293 records**
