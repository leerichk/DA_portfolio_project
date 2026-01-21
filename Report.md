# Project 2: Superstore Sales Performance Analysis

## 1. ASK
### **Introduction :**
The Superstore has seen consistent sales volume, but the management team is concerned that revenue growth has stalled and customer acquisition is slowing in certain regions. This analysis aims to identify trends in sales performance across various product categories, regions, and time periods. The superstore sales dataset used for this project is publicly available on Kaggle. This dataset contains transaction records for orders, including date, region, product category, sales, and other details

### **Questions :**
1. Which product categories contribute the most total revenue?
2. How do sales growth patterns differ across regions, and which regions show the strongest and most consistent revenue growth?
3. Are there any clear trends or seasonality in sales over time? Are there any months with exceptionally high sales?

### **Objectives :**
To analyse sales performance and demand trends to support inventory planning, marketing strategy, and identify revenue growth opportunities.

## 2. PREPARE & CLEANING
**Dataset:** `Superstore Sales Dataset.csv`

### **Data Source:**
[Superstore Sales Dataset](https://www.kaggle.com/datasets/rohitsahoo/sales-forecasting)

**License:**  [GPL 2](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html)

**Data Structure:** 
- Key variables:
  - `Row ID`: A unique identifier for each row.
  - `Order ID`: A unique identifier for each customer’s order.
  - `Order Date`: The date when the product was ordered.
  - `Ship Date`: The date when the product was shipped.
  - `Ship Mode`: The shipping mode specified by the customer.
  - `Customer ID`: A unique identifier for each customer.
  - `Customer Name`: The name of the customer.
  - `Segment`: The segment to which the customer belongs.
  - `Country`: The country of residence of the customer.
  - `City`: The city of residence of the customer.
  - `State`: The state of residence of the customer.
  - `Postal Code`: The postal code of the customer.
  - `Region`: The region where the customer resides.
  - `Product ID`: A unique identifier for the product.
  - `Category`: The category of the product ordered.
  - `Sub-Category`: The sub-category of the product ordered.
  - `Product Name`: The name of the product.
  - `Sales`: The revenue of the order. (All values are assumed to be in USD ($), though not explicitly labelled.)


**Scope:** Jan 2015 - Dec 2018

### **Limitations:**
- Since the dataset does not include `Discount` and `Profit` columns, this report may not have provided a comprehensive analysis of the company's overall profit performance. However, this analysis focuses on sales performance and demand patterns, highlighting areas where high sales concentration is observed.
- This dataset may not reflect current 2024 economic inflation or market conditions.

Before analysis, the dataset was reviewed to understand its structure and potential quality issues:
- Verified that the dataset contained no duplicate records and no missing values.
- Validated date fields to ensure they were correctly formatted.
- Raw sales figures contained floating-point decimals (e.g., $957.5775). These were rounded to two decimal places to align with standard currency reporting.
- `Year` and `Month` columns were created to support analysis (Extracted from `Order Date`).


## 3. ANALYSIS
Insights were generated using Excel Pivot Tables, focusing on 4 key dimensions: **Overall Sales Trends**, **Product Contribution**, **Regional Sales**, and **Seasonality**.


### 3.1 Pivot Table 1 (Overall Sales Trends)
<img width="249" height="154" alt="image" src="https://github.com/user-attachments/assets/11493014-652e-4630-8fb4-cd95bbc97aaa" />

**Observation:** Sales slightly declined from 2015 to 2016 but recovered strongly in 2017, peaking in 2018.  
**Insight:** This upward trend suggests market maturity or effective sales strategies in 2016. The initial decline indicated short-term demand fluctuations, while the recovery suggested improved market conditions or better sales strategies. The company is currently growing, with 2018 setting a new performance baseline. To maintain sales momentum, the company should review changes after 2016 to replicate successful growth drivers.


### 3.2 Pivot Table 2 (Product Contribution)
<img width="484" height="490" alt="image" src="https://github.com/user-attachments/assets/c7890241-9a3e-4477-90ea-0def69b48b16" />


**Observations:**
- Category Level: Revenue is balanced across categories, led by Technology (36.59%), followed closely by Furniture (32.22%) and Office Supplies (31.19%).
- Sub-Category Level: Sales are highly concentrated in three sub-categories: Phones, Chairs, and Storage, which generate over 38% of total revenue.


**Insights:** While the categories seem balanced, the business heavily relies on specific “Hero Products” (Phones & Chairs). Inventory shortages in these products would disproportionately impact revenue. Therefore, these three sub-categories should be prioritized to ensure supply chain resilience and strengthen marketing. Also, the technology category drives sales, so focus on demand forecasting and inventory planning for these products.

### 3.3 Pivot Table 3 (Regional Sales)
<img width="427" height="739" alt="image" src="https://github.com/user-attachments/assets/c5150d43-4ce3-49dc-aa0a-eaf2fae04246" />


**Observation:** Sales are concentrated in a few large states, with California, New York, Texas, and Washington collectively contributing a significant portion of total sales. Conversely, many smaller states show irregular sales patterns, with minimal or zero sales in certain years.  
**Insight:** The "Big 4" states act as the engine of the business. Therefore, the company should focus on inventory availability, customer maintenance, and targeted marketing in these high-contributing areas. In addition, smaller states show inconsistent presence and uneven market penetration. This indicates varying levels of demand maturity across states, with some markets still underdeveloped. The company should differentiate its regional strategy by maintaining stable operations in mature markets.

### 3.4 Pivot Table 4 (Seasonality)
<img width="654" height="347" alt="image" src="https://github.com/user-attachments/assets/d501456a-fc98-447a-911f-40b93d8a825f" />

**Observation:** Sales consistently peak in Q4 (October – December), with November and December accounting for the highest volume. A secondary, smaller peak is often observed in September.  
**Insight:** The Q4 sales peak overlaps with the Holiday Season (Black Friday, Christmas). The September activity likely correlates with "Back to School" demand for Office Supplies and Technology. To effectively manage peak demand and prevent stock shortages, marketing should launch "Early Bird" campaigns in October to capture demand before competitors, and logistics and inventory planning must ramp up in August to prepare for this predictable year-end surge.


### 3.5 Summarise
1. **Growth:** Revenue is trending upward, peaking in 2018.
2. **Product Contribution**: Technology is the primary driver, with high dependency on Phones and Chairs.
3. **Regional Sales**: Revenue is heavily concentrated in coastal hubs (California, New York, Washington) and Texas.
4. **Seasonality**: The business is highly seasonal, with the majority of revenue generated in the final quarter of the year.


## 4. VISUALISATION
<img width="1728" height="1009" alt="image" src="https://github.com/user-attachments/assets/94b29712-a93c-434c-9c19-efd09d52a17d" />




**[View interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/eric.lee4715/viz/SalesPerformanceAnalysis20152018/Overview?publish=yes)**


### Dashboard Overview
The project was completed using Excel for data preparation and Tableau for visualisation. This dashboard provides an end-to-end analysis of sales performance from 2015 to 2018, focusing on overall growth, product concentration, geographic distribution, and seasonal patterns. The dashboard allows stakeholders to interactively filter by Year and Region to identify trends.

### Key Findings
**1. Strong overall growth driven by recent years**  
Over the four-year period, total sales reached $2.26 million, with a significant 20.3% year-over-year increase in 2018. Signalling a successful shift in sales strategy.

**2. Revenue is concentrated in a small number of product sub-categories**  
While revenue appears balanced across the three main categories (Furniture, Office Supplies, Technology), it is heavily reliant on specific sub-categories. Phones and Chairs alone drive a disproportionate share of revenue. This concentration creates a supply chain risk—if these two items go out of stock, revenue will decrease.

**3. Sales performance varies significantly by geography**  
Sales are heavily concentrated in a few large states, particularly California, which alone contributes nearly 20% of the total revenue, followed by New York and Texas. Conversely, areas of the central United States show low market penetration, highlighting the uneven regional performance and potential growth opportunities in states that are currently low penetration rates.

**4. Clear seasonality with strong year-end peaks**  
Monthly sales trends reveal consistent seasonality across all years, with outstanding peaks in Q4 (September–December). This pattern suggests demand is strongly influenced by year-end purchasing behaviour, emphasising the importance of proactive inventory and staffing planning during peak periods. This confirms that end-of-year holidays and budget cycles are the primary revenue drivers.

### Business Implications
1. **Protect the "Core" market**: Ensure stock availability for Phones and Chairs, and maintain high service levels in California and New York, as these are engines of the business.
2. **"Year-end Speed" Strategy**: Logistics and staffing must be ramped up starting in August to prevent bottlenecks during the peak season in Q4.
3. **Expansion vs. Efficiency**: For underperforming states, management should decide whether to aggressively attract customers or reduce logistics costs to focus solely on high-yield regions.


