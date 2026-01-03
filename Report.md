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

**Scope:** Jan 2020 - SEP 2025

## 3. PROCESS
**Data Cleaning Steps:**
1. Convert column "UnitPrice", "Disocunt" and "ShippingCost" into "Currency" data type, and round up "Discount" into 2 decimal places.
2. Transactions with **nagative quantity** and **positive unit price** were treated as refunds. There are 996 records (2%) appears to be a refund. Refund records were separated into a dedicated Refunds sheet for independent analysis.
3. Transactions with both **negative quantity** and **negative unit price** were considered invalid and removed, as they are inconsistent with standard sales or refund behavior. And it is found 1,493 records (3%) in total.
4. To support analysis, several derived columns were created:
   - TotalRevenue = Quantity × UnitPrice
   - Year and Month

**Total 47,293 records** after removed refund and invalid records.

## 4. Analysis
Clean sales data was used to create pivot tables for:
- Sales trends over time
- Product category performance
- Regional sales patterns
- Payment method impact

Refund data was analyzed separately using focused pivot tables to identify:
- Categories with high refund activity

**This separation ensures that sales performance metrics are not distorted by refund transactions.**








