# Project 2: Sales Analysis

## 1. ASK
### **Background :** 
//

### **Questions :**
1. Which product categories generate the most profit?
2. What are the differences in sales growth and profitability across Regions?
3. Are there any clear trends or seasonality in sales over time?

### **Objectives :**
To analyse sales performance to optimize inventory, marketing, and identify growth opportunities.

## 2. PREPARE
**Dataset :** `Superstore Sales Dataset.csv`

### **Data Source:**
[Superstore Sales Dataset](https://www.kaggle.com/datasets/rohitsahoo/sales-forecasting)

**License:**  [GPL 2]([https://creativecommons.org/publicdomain/zero/1.0/](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html))

**Data Structure:** 
- Key variables:
  - Row ID: A unique identifier for each row.
  - Order ID: A unique identifier for each customer’s order.
  - Order Date: The date when the product was ordered.
  - Ship Date: The date when the product was shipped.
  - Ship Mode: The shipping mode specified by the customer.
  - Customer ID: A unique identifier for each customer.
  - Customer Name: The name of the customer.
  - Segment: The segment to which the customer belongs.
  - Country: The country of residence of the customer.
  - City: The city of residence of the customer.
  - State: The state of residence of the customer.
  - Postal Code: The postal code of the customer.
  - Region: The region where the customer resides.
  - Product ID: A unique identifier for the product.
  - Category: The category of the product ordered.
  - Sub-Category: The sub-category of the product ordered.
  - Product Name: The name of the product.
  - Sales: The profit of the product.


**Scope:** Jan 2015 - Dec 2018

Before cleaning, the dataset was reviewed to understand its structure and potential quality issues:
- Checked column names, data types, and missing values
- Reviewed date fields for consistency and formatting
- Verified whether duplicate records were present

**This dataset is no dulplcated and null values found.**  
Some Sales column numbers have more than two decimal places. This may be the result after deducting discounts, shipping costs, and other miscellaneous items. For easier analysis, the Sales column numbers are rounded to two decimal places. In addition, several columns were created to support analysis, including Year and Month.

## 3. ANALYSIS
After cleaning and transformation, clean sales data was used to create pivot tables for:


