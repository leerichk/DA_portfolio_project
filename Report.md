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
**Dataset :** `Online Sales Data.csv`

### **Data Source:**
[Online Sales Dataset - Popular Marketplace Data]([https://www.kaggle.com/datasets/yusufdelikkaya/online-sales-dataset](https://www.kaggle.com/datasets/shreyanshverma27/online-sales-dataset-popular-marketplace-data))

**License:**  [CC0: Public Domain](https://creativecommons.org/publicdomain/zero/1.0/)

**Data Structure:** 
- Key variables:
  - Transaction ID: A unique identifier for each sales transaction (invoice).
  - Date:Date of the sales transaction.
  - Product Category: The category to which the product belongs.
  - Product Name: Specific name or model of the product being sold.
  - Units Sold: The number of units sold in the transaction.
  - Unit Price: The price per unit of the product in the transaction currency.
  - Total Revenue: Total amount of money earned from sales transactions (Quantity * Unit Price).
  - Region: Geographic region where the transaction took placed.
  - PaymentMethod: The payment method used.

- datatype: text, date time, number

**Scope:** Jan 2024 - AUG 2024

## 3. PROCESS
**Data Cleaning Steps:**
1. Check if there any null or duplicate values and no record found.
2. Check if the values of "Total Revenue" columns correct by using IF function, no invalid records found.
3. Convert "Unit Price" and "Total Revenue" columns into Currency data type.
4. To support analysis, "Month" columns were created.

## 4. Analysis
Clean sales data was used to create pivot tables for:
- Sales trends over time
- Product category performance
- Regional sales patterns
- Payment method impact

Refund data was analyzed separately using focused pivot tables to identify:
- Categories with high refund activity

**This separation ensures that sales performance metrics are not distorted by refund transactions.**








