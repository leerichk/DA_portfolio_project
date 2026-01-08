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
1. Check if there any null or duplicate values, and no record found.
2. Check if the values of "Total Revenue" columns correct by using IF function, and no invalid records found.
3. Convert "Unit Price" and "Total Revenue" columns into Currency data type.
4. To support analysis, "Month" columns were created.

## 4. Analysis in Pivot Table
Cleaned sales data was used to create pivot tables for:
- Sales trends over time
- Product category performance
- Regional sales patterns
- Payment method impact

### 4.1 Sales trends over time (*Pivot_Sales_Trend*)
<img width="289" height="239" alt="image" src="https://github.com/user-attachments/assets/585aa916-6dde-4457-aa6c-569283dc5736" />

- **Key Insight:** Monthly revenue was approximately the same, however May sales had a big dip and June saw the highest amount of sales. This might suggest that seasonality or execution impacted sales.
- **Evidence:** The highest monthly income is June ($20,898.76) followed at a considerable distance by any other month. The lowest montly income is May ($5,491.41), less than half of others months larger revenue. Secondly, sales vary widely by month (from $5.5-20.9K) so the sales is not likely growing at a consistent rate.
- **Business Impact:** Successful aspects of high-sale months can be analyzed,  such as promotional activity, seasonality demand, etc, and then reapplied for other months. For low-sales months, risks may be evaluated, including the availability of inventories, the strength of promotional activities, or other external factors.

### 4.2 Product Category Performance by Region (*Pivot_Category_Region*)
<img width="591" height="219" alt="image" src="https://github.com/user-attachments/assets/593793ef-0319-4fb3-8dd9-7d1bec10c99e" />

- **Key Insight:** Electronics and home appliances contributed to be the best selling categories in all regions, while North America had the largest revenue of sales.  Thsi perference by region indicates potential for both optential category marketing, and the optimizatino of category inventory. Categories with lower revenue (books and beauty productes), signal that they are niche marketes in various regions.
- **Eveidence:** The category with the most revenue is electronics, $47,029.19 in sum (around 45% of total). For regional performance, North Amaerica posting the largest overall revenue and leadership in eletroncis and home appliances; Asia saw high demand for soprting goods and clothing: Europe contributed steadily across most categories but at a lower rate of revenue.
- **Business Impact:** The categories of Electronics and Home Appliances dominate the market. It is suggest that these cateories require more focus on inventory investment and marketing tactics. Local variation in category performance allows for regional marketing focus, for example, pushing Sports products in Asia and electronics in North America. Also, poor-perfoming categoies need to be considered in terms of pricing strategies but not as target for global extension.

### 4.3 Payment Method Analysis (*Pivot_Payment*)
<img width="426" height="133" alt="image" src="https://github.com/user-attachments/assets/cb6db8f5-7076-4328-9216-0938d006e9e6" />

- **Key Insight:** Credit Card leads in the aggregated total revenue, it also records the highest sales as well as total transactinos, while PayPal with second-highest usgae, but lower average transaction amount. Both reflect customers' unique spending behaviour down by payment type.
- **Evidence:** Credit Card accounts for  about 59% of total revenue and 50% of all transactions, debit card has the highest average transaction value (~$548 per transaction), and PayPal generates similar revenue to debit card but with double the transaction count, implying smaller purchase sizes.
- **Business Impact:** Credit Card should be the primary supported and optimized payment method, including chekout prioritization and promotions. Also, the average transaction order of debit card was high, indicating the possibility of attract high-value customers with incentives or loyalty programs. PayPal has a high transaction amount but low spend per transaction, indicating an opportunity to apply bundling strategies to increase sales.

## 5. Visualisation in Tableau










