# Project 2: Sales Analysis

## 1. ASK
### **Introduction :** 
This analysis aims to uncover trends in sales performance across product categories, regions, and periods. The superstore sales dataset used for this project is publicly available on Kaggle. This dataset contains transaction records for orders, including date, regions, products categories, sales, etc. The goal of this analysis it to find sales pattern, trends and possible suggestions to improve businessoperations using Excel and Tableau. 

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

**License:**  [GPL 2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html)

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

### 3.5 Summarise
Sales growth accelerated after a slowdown, reaching its highest annual sales figure in 2018. Revenue was concentrated in a few subcategories, with technology contributing the most, and sales were highly dependent on a few core states. Furthermore, sales peaked in the Q4, particularly in November and December, driven by seasonal consumer behavior and a second demand peak also occurred in September and October.


## 4. VISUALISATION
<img width="1728" height="1009" alt="image" src="https://github.com/user-attachments/assets/94b29712-a93c-434c-9c19-efd09d52a17d" />


[View interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/eric.lee4715/viz/SalesPerformanceAnalysis20152018/Overview?publish=yes)


### Dashboard Overview
The project was completed using Excel for data preparation and Tableau for visualisation. This dashboard provides an end-to-end analysis of sales performance from 2015 to 2018, focusing on overall growth, product concentration, geographic distribution, and seasonal patterns. The objective is to support data-driven decisions in inventory planning, marketing focus, and regional strategy.

### Key Findings
**Strong overall growth driven by recent years**  
Over the four-year period, total sales reached $2.26 million, with a significant 20.3% year-over-year increase in 2018. This indicates strong momentum, following a slight decline in 2016.

**Revenue is concentrated in a small number of product sub-categorie**  
Sales are relatively balanced across the three categories, but a few sub-categories, like Phones, Chairs, Storage, and Machines, make up a disproportionate share of total revenue. This suggests prioritizing these products in inventory and promotional strategies.

**Sales performance varies significantly by geography**  
Sales are heavily concentrated in a few large states, particularly California, which alone contributes nearly one-fifth of the total revenue.  Other major contributors include New York and Texas, highlighting the uneven regional performance and potential growth opportunities in states that are currently underpenetrated.

**Clear seasonality with strong year-end peaks**  
Monthly sales trends reveal consistent seasonality across all years, with noticeable peaks in Q4 (September–December). This pattern suggests demand is strongly influenced by year-end purchasing behaviour, underscoring the importance of proactive inventory and staffing planning during peak periods.

### Business Implications
- Prioritize investing in inventory and marketing for high-performing sub-categories that generate the majority of revenue.
- Enhance regional strategies in top-performing states while exploring targeted expansion in underperforming regions.
- Align inventory planning and promotional campaigns with anticipated year-end demand spikes to maximize sales opportunities.


