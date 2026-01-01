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


## 3. PROCESS
**Data Cleaning Steps:**
