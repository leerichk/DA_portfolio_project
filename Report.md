# Project 2: Sales Analysis

## 1. ASK
### **Introduction :** 
//

### **Questions :**
1. Which product categories contribute the most to total sales, and are there highly popular products that may pose potential profitability risks due to heavy discounting or sales concentration?
2. How do sales growth patterns differ across regions, and which regions show the strongest and most consistent revenue growth?
3. Are there any clear trends or seasonality in sales over time?

### **Objectives :**
To analyse sales performance and demand trends to support inventory planning, marketing strategy, and identify revenue growth opportunities.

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
- Overall Sales Trend
- Product Contribution
- Regional Sales Growth
- Seasonality

### 3.1 Pivot Table 1: Overall Sales Trend
<img width="249" height="154" alt="image" src="https://github.com/user-attachments/assets/11493014-652e-4630-8fb4-cd95bbc97aaa" />

  Sales declined slightly from 2015 to 2016, but then experienced strong growth in 2017 and 2018, reaching its highest level in 2018. The initial decline indicated short-term demand fluctuations, while the subsequent recovery suggested improved market conditions or more effective sales strategies in the later years. The company should review the changes implemented after 2016 to identify the successful drivers of growth and replicate these strategies to sustain sales momentum.

### 3.2 Pivot Table 2: Product Contribution
<img width="485" height="491" alt="image" src="https://github.com/user-attachments/assets/eb451244-c18a-4ea0-aedc-870c27cf9689" />

  Technology stands as the largest revenue contributor, accounting for a significant 36.59% of total sales. Furniture follows closely with 32.22%, while Office Supplies contribute 31.19%. This distribution suggests a relatively balanced allocation across the three categories. Although revenue is not heavily reliant on a single category, Technology plays a crucial role in driving overall sales performance. Consequently, the company should prioritize demand forecasting and inventory planning for Technology products, as fluctuations in this category could have a disproportionate impact on total revenue.

Furthermore, a small number of sub-categories, including Phones (14.49%), Chairs (14.27%), and Storage (9.70%), collectively contribute over 38% of total sales. This indicates a high level of concentration in sales within a few high-demand sub-categories, suggesting that customer demand is focused on specific product types rather than being evenly distributed. Therefore, these key sub-categories should be treated as priority products for inventory availability and targeted marketing. On the other hand, lower-contributing sub-categories may require review to assess their strategic importance.

### 3.3 Pivot Table 3: Regional Sales
<img width="426" height="736" alt="image" src="https://github.com/user-attachments/assets/45cd0dc1-d29c-4cc1-8760-0d02eff3ed16" />

Sales are heavily concentrated in a few large states, with California (446,306), New York (306,361), Texas (168,573), and Washington (135,207) collectively contributing a substantial portion of total sales over the four-year period.  This makes revenue performance highly dependent on a small number of core markets, making overall sales highly sensitive to demand fluctuations in these states.  Therefore, these high-contributing states should be prioritized for inventory availability, customer retention initiatives, and targeted marketing.  However, the company should also monitor the concentration risk from over-reliance on a limited number of markets.  While some states, like California, New York, and Texas, show consistent sales growth over time, many smaller states exhibit highly volatile or irregular sales patterns, including years with minimal or no sales activity. This suggests uneven market penetration and varying levels of demand maturity across states, with some markets still underdeveloped or opportunistic rather than stable revenue sources.  Consequently, the company should differentiate its regional strategy by maintaining stable operations in mature markets while selectively evaluating whether investment in smaller, volatile states can be scaled efficiently or should remain low-priority.

### 3.4 Pivot Table 4: Seasonality
<img width="654" height="347" alt="image" src="https://github.com/user-attachments/assets/d501456a-fc98-447a-911f-40b93d8a825f" />

Sales consistently reach their peak in the Q4 of the year, with November (350,162) and December (321,480) being the most significant contributors. These two months collectively account for a substantial portion of the total annual sales across all four years. Customer purchasing behavior exhibits a strong year-end seasonal pattern, likely influenced by holiday demand and end-of-year purchasing cycles. To effectively manage peak demand and prevent stock shortages during this critical sales period, inventory stocking, logistics capacity, and marketing campaigns should be scaled up in advance of Q4. Additionally, marketing initiatives and inventory planning should also consider early autumn demand to maximize revenue opportunities beyond the year-end peak.

### Key Findings

1. **Sales growth accelerated in recent years after an initial slowdown.**

Total sales declined slightly from 2015 to 2016 but rebounded strongly in 2017 and 2018, with 2018 recording the highest annual sales. This indicates improving demand conditions and underscores the significance of sustaining growth strategies implemented after 2016.

2. **Revenue is relatively balanced across major product categories, but sales are concentrated within a few sub-categories.**

Technology is the largest category contributor, accounting for 36.6% of total sales, followed closely by Furniture and Office Supplies. However, a small number of sub-categories, such as Phones, Chairs, and Storage, account for a disproportionate share of total revenue, suggesting a reliance on key products.

3. **Sales performance is heavily dependent on a small number of core states.**

States like California, New York, Texas, Washington, and Pennsylvania contribute a significant portion of total sales, while many other states exhibit low or volatile sales patterns. This concentration increases exposure to demand fluctuations in core markets.

4. **Clear seasonality exists, with strong sales peaks toward the end of the year.**

Sales consistently peak in Q4, particularly in November and December, indicating strong year-end demand driven by seasonal purchasing behavior.

5. **An additional demand peak occurs in September.**

September consistently shows high sales across multiple years, suggesting a secondary purchasing cycle that presents opportunities for targeted marketing and inventory planning outside of the year-end peak.





