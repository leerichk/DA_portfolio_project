# 1. Problem Definition
## 1.1 Background
A mid-sized restaurant group is planning to expand its business by opening a new Japanese restaurant in Kowloon. Due to budget constraints, the company can only invest in one new location at this stage. 

Management is currently divided on two key strategic decisions:
1. Which district in Kowloon offers the best opportunity for a new Japanese restaurant?
2. What pricing strategy should be adopted to maximize business performance?

While prime districts such as Mong Kok and Tsim Sha Tsui attract high customer traffic, they are also characterized by intense competition and high rental costs. On the other hand, less popular districts may offer lower operating costs but could suffer from insufficient customer demand. To reduce investment risk, management requires data-driven insights rather than relying solely on intuition or market trends.

## 1.2 Business Question
**What is the optimal location and pricing strategy for opening a new Japanese restaurant in Kowloon?**


To answer the main business question, the analysis will investigate the following:

### **Location Analysis**
- Which Kowloon districts have the highest concentration of Japanese restaurants?
- How does restaurant density vary across different districts?
- Are highly competitive districts necessarily associated with better market opportunities?

### **Pricing Analysis**
- What are the prevailing price ranges of Japanese restaurants across Kowloon?
- Is there a relationship between pricing level and restaurant popularity or customer ratings?

## 1.3 Goal
The goal of this analysis is to identify data-supported recommendations regarding:
1. The most suitable district in Kowloon for a new Japanese restaurant.
2. The most suitable pricing strategy for market entry.
3. Potential market gaps that can provide a competitive advantage.

# 2. Data Collection and Organization
## 2.1 Data Collection
To support the location and pricing analysis, restaurant data was collected directly from the Google Places API instead of relying on static datasets obtained from public repositories.This approach was chosen to ensure that the analysis reflects the most current market conditions and customer opinions available at the time of data collection.The Google Places API provides real-time business information, including restaurant names, ratings, review counts, locations, and other attributes that are relevant for market analysis.

## 2.2 Data Source
**Source:** Google Places API (Nearby Search)API  
**Endpoint:** `https://maps.googleapis.com/maps/api/place/nearbysearch/json`

## 2.3 Data Collection Methodology
To improve geographic coverage and reduce sampling bias, multiple scanning points were established across four major Kowloon districts:

| **Tsim Sha Tsui** | **Mong Kok** | **Kwun Tong** | **Sham Shui Po** |
| ------------- | ------------- | ------------- | ------------- |
| Harbour City | Langham Place | APM | V Walk |
| The ONE | Pioneer Centre | Kwun Tong Business Area | Dragon Centre |
| K11 | MOKO | Tsui Ping | Apliu Street |
| East Tsim Sha Tsui | Sino Centre | Yue Man Centre | Mei Ho House|

Each scanning point was queried separately using the Nearby Search API. The results from all locations were subsequently combined and duplicate records were removed where necessary.

Due to time and API quota constraints, the study focused on four representative Kowloon districts covering premium, mass-market, commercial, and residential market characteristics.

## 2.4 Data Collection Result
A total of **177 Japanese restaurants** were identified across the selected Kowloon districts.The collected data was exported into a CSV file for further cleaning, transformation, and analysis.

## 2.5 Data Reliability
The Google Places API was selected because it is one of the most widely used location intelligence platforms and aggregates information from business owners, Google Maps users, and customer reviews.Advantages of this data source include:
- Frequently updated business information
- Large volume of user-generated reviews
- Broad geographic coverage
- Consistent data structure suitable for analysis

However, several limitations should be acknowledged:
- Ratings may be influenced by self-selection bias, as customers with strong opinions are more likely to leave reviews.
- Some restaurants may have limited review counts, reducing rating reliability.
- Nearby Search results depend on search radius and scanning locations, which may not capture every Japanese restaurant operating in Kowloon.
- Rental costs, revenue, and foot traffic data are not available through the API and therefore cannot be directly analyzed.

The dataset was deemed suitable for exploratory analysis aimed at identifying:
- Competitive intensity by district
- Distribution of restaurant pricing levels
- Customer rating patterns
- Potential market opportunities for a new Japanese restaurant in Kowloon

# 3. Data Cleaning and Preparation
Before conducting any analysis, the dataset was examined to identify missing values, data consistency issues, and unusual distributions that could affect the reliability of the results.The dataset contained 177 Japanese restaurants and 8 variables, including district, restaurant name, rating, review count, pricing information, and geographic coordinates.

## 3.1 Missing Values Summary
| **Column** | **Missing Values** |
| --- | --- |
| Rating | 1 |
| Price_Level | 136 |
| Other Fields | 0 |

The assessment revealed two data quality issues:
1. One missing value in the Rating field.
2. A substantial number of missing values in the Price_Level field.

### 3.1.1 Rating Field
The Rating variable contained only one missing observation, representing approximately 0.56% of the dataset.Since customer ratings play an important role in subsequent analyses and the missing proportion was negligible, the affected record was removed from the dataset.  

`df = df.dropna(subset=['Rating'])`  

After removal, 176 valid observations remained.

### 3.1.2 Price Level
The Price_Level field contained 136 missing values, accounting for approximately 76.8% of all records.Further investigation suggested that many restaurants on Google Maps do not provide pricing information, particularly smaller independent restaurants and newly established businesses.Removing these observations would significantly reduce the available sample size and introduce unnecessary bias into the analysis.Therefore, missing values were retained and categorized as "Unknown".  

`df['Price_Level'] = df['Price_Level'].fillna('Unknown')`

## 3.2 Price Category Standardization
To improve readability and business interpretation, numerical pricing levels provided by Google Places were converted into descriptive labels.

| **Original Value** | **Label** |
| --- | --- |
| 1 | $ (cheap) |
| 2 | $$ (medium) |
| 3 | $$$ (slightly expensive) | 
| 4 | $$$$ (extremely expensive) |
| Unknown | Unknown |

This transformation makes pricing segments easier to interpret during exploratory and business analyses.

## 3.3 Distribution Assessment
Descriptive statistics showed that restaurant ratings ranged from 2.6 to 5.0, which is consistent with typical customer review behavior on Google Maps.The Reviews_Count variable exhibited a highly right-skewed distribution, with a small number of well-known restaurants receiving thousands of reviews while many smaller restaurants received relatively few reviews.Although the distribution was uneven, it reflects realistic market conditions rather than data quality problems. Therefore, no outlier removal was performed.

## 3.4 Final Dataset
After cleaning and transformation:
- Records with missing ratings were removed.
- Missing price information was retained as "Unknown".
- Pricing levels were standardized into business-friendly categories.
- No unreasonable values were identified.

The cleaned dataset was exported for subsequent data analysis.

# 4. Exploratory Data Analysis
## 4.1 Market Saturation by District
The first objective was to understand the level of market saturation across the selected Kowloon districts.
| **District** | **Number of Restaurants** | **Average Rating** | **Total Reviews** |
| --- | --- | --- | -- |
| Kwun Tong | 61 | 4.09 | 14,978 |
| Mong Kok | 57 | 4.10 | 18,351 |
| Tsim Sha Tsui | 48 | 4.35 | 11,130 |
| Sham Shui Po | 10 | 3.97 | 777 |

### 4.1.1 Key Findings
- Kwun Tong and Mong Kok contain the largest number of Japanese restaurants, indicating a highly developed and competitive market.
- Mong Kok generated the highest total review volume, suggesting strong customer engagement and visibility.
- Tsim Sha Tsui achieved the highest average rating (4.35), indicating generally strong customer satisfaction despite having fewer restaurants than Kwun Tong and Mong Kok.
- Sham Shui Po contained significantly fewer Japanese restaurants and generated substantially lower review activity.

### 4.1.2 Business Implications
The results suggest that Mong Kok and Kwun Tong are highly saturated markets with a large number of competitors. In contrast, Sham Shui Po appears relatively underdeveloped, although lower review activity may indicate weaker customer engagement.Tsim Sha Tsui presents an interesting balance between customer satisfaction and market size, warranting further investigation.


## 4.2 Relationship Between Pricing and Customer Satisfaction
To evaluate whether pricing strategy influences customer perception, restaurants with available pricing information were grouped by price category.
| **Price Segment** | **Number of Restaurants** | **Average Rating** | **Average Reviews** |
| --- | --- | --- | --- |
| $ (Cheap) | 1 | 4.20 | 537 |
| $$ (Medium) | 34 | 3.96 | 597.97 |
| $$$ (Slightly Expensive) | 4 | 4.18 | 706.50 |
| $$$$ (Extremely Expensive) | 2 | 4.25 | 197.50 |

### 4.2.1 Key Findings
- Medium-priced restaurants represent the majority of restaurants with available pricing data.
- Higher-priced restaurants generally received slightly higher ratings than medium-priced restaurants.
- Restaurants in the $$$ category also recorded the highest average review counts.

### 4.2.2 Business Implications
A preliminary pattern suggests that customers may perceive premium dining experiences more favorably.

However, the available pricing data covers only a subset of restaurants, and the sample size for higher-priced segments is limited. Therefore, these findings should be interpreted cautiously.

## 4.3 Competitive Intensity Analysis
To identify competitive pressure within each district, the density of strong competitors was examined.

- Restaurants with **Rating >= 4.2** and **Reviews_Count >= 500** were classified as strong competitors.

| **District** | **Restaurants** | **Strong Competitors** | **Competitor Density (%)** |
| --- | --- | --- | --- |
| Mong Kok | 57 | 5 | 8.77 |
| Tsim Sha Tsui | 48 | 3 | 6.25 |
| Kwun Tong | 61 | 3 | 4.92 |
| Sham Shui Po | 10 | 0 | 0.00 |

### 4.3.1 Key Findings
- Mong Kok exhibits the highest concentration of strong competitors.
- Tsim Sha Tsui also shows substantial competitive pressure despite having fewer restaurants.
- Kwun Tong has the largest restaurant count but a relatively lower density of top-performing competitors.
- No strong competitors were identified in Sham Shui Po.

### 4.3.2 Business Implications
Entering Mong Kok would likely require competing directly against several highly established restaurants.

Kwun Tong may offer a more balanced environment, combining significant market presence with relatively lower concentrations of top-tier competitors.

Sham Shui Po faces the least competitive pressure, but limited customer engagement indicators suggest potential demand constraints.

# 5. Data Visualization and Insights
To transform the cleaned dataset into actionable business insights, three interactive dashboards were developed using Tableau. Each dashboard focuses on a different aspect of the market: overall market conditions, competitive landscape, and pricing strategy.

## 5.1 Dashboard 1: Market Overview
<img width="1516" height="874" alt="image" src="https://github.com/user-attachments/assets/784824e5-2c88-470b-9cf0-093004d63818" />

The Market Overview dashboard provides a high-level summary of the Japanese restaurant market in Kowloon.

**KKey Metrics**  
| KPI | Value |
| --- | --- |
| Total Japanese Restaurants | 176 |
| Average Rating | 4.16 | 
| Median Reviews Count | 141 |
| Strong Competitors | 11 |

*A strong competitor is defined as a restaurant with a rating of at least 4.2 and more than 500 customer reviews.*

**Geographic Distribution Map**  
A map visualization was created to display the spatial distribution of Japanese restaurants across four selected districts:
- Mong Kok
- Tsim Sha Tsui
- Kwun Tong
- Sham Shui Po

The map shows that restaurants are heavily concentrated in Mong Kok, Tsim Sha Tsui, and Kwun Tong, while Sham Shui Po contains significantly fewer Japanese restaurants.

**Rating vs Reviews Scatter Plot**  
A scatter plot was used to examine the relationship between customer satisfaction (rating) and customer engagement (review count).Key observations include:
- Most restaurants have ratings between 3.8 and 4.6.
- Review counts are highly skewed, with a few well-known restaurants accumulating over 1,000 reviews.
- High ratings do not always correspond to high review volumes.
- Several restaurants exhibit strong ratings but relatively low review counts, suggesting potential "hidden gems" with growth opportunities.

**Restaurant Count by District**  
A bar chart was used to compare market saturation among districts.
| District | Number of Restaurants |
| --- | --- |
| Kwun Tong | 61 |
| Mong Kok | 57 |
| Tsim Sha Tsui | 48 |
| Sham Shui Po | 10 |

**Business Insight**
The market is highly concentrated in Kwun Tong, Mong Kok, and Tsim Sha Tsui. Although Sham Shui Po has substantially lower competition, its small market size may indicate weaker customer demand for Japanese cuisine.

## 5.2 Dashboard 2: District Competition Analysis
<img width="1516" height="874" alt="image" src="https://github.com/user-attachments/assets/d82d06fe-259a-459c-9736-2d903c48b869" />

The second dashboard focuses on evaluating competitive intensity across districts.

**Rating Distribution Heatmap**  
A heatmap was used to visualize the number of restaurants within each rating category across districts.Key findings:
- Tsim Sha Tsui contains the highest concentration of restaurants rated 4.0 and above.
- Mong Kok has a large number of restaurants but also displays a wider spread of ratings.
- Sham Shui Po has fewer highly rated restaurants overall.

This suggests that customer expectations and service standards may be higher in Tsim Sha Tsui.

**Strong Competitor Comparison**  
A bar chart was used to compare the number of strong competitors across districts.
| District | Strong Competitors |
| --- | --- |
| Mong Kok | 5 |
| Kwun Tong | 3 |
| Tsim Sha Tsui | 3 |
| Sham Shui Po | 0 |

Although Mong Kok contains the largest number of strong competitors, this should be interpreted alongside its larger market size.

**Competitor Location Map**  
Strong competitors are highlighted in red on the district map.This visualization reveals that:
- Strong competitors cluster around major commercial and shopping areas.
- Mong Kok contains several closely positioned strong competitors.
- Tsim Sha Tsui also contains multiple premium-performing restaurants concentrated within a relatively small area.
- Kwun Tong contains fewer high-performing competitors despite having the largest number of restaurants.

**Business Insight**  
Mong Kok appears to be the most competitive district due to the presence of multiple established and highly reviewed restaurants. In contrast, Kwun Tong exhibits a lower concentration of strong competitors despite its large restaurant population, suggesting potential market opportunities.

## 5.3 Dashboard 3: Pricing Strategy Analysis
<img width="1516" height="874" alt="image" src="https://github.com/user-attachments/assets/ab62329a-51d5-42cd-840e-b95e82b09820" />

The final dashboard examines the relationship between price positioning and customer response.

**Data Limitation**  
Price information was available for only 41 of the 176 restaurants collected from Google Places API.Therefore, pricing-related findings should be interpreted as indicative rather than conclusive.

**Price Segment Distribution**  
A stacked bar chart was used to compare the number of restaurants across different price segments.Key observations:
- Most restaurants in Mong Kok and Kwun Tong are positioned within the medium-price ($$) segment.
- Tsim Sha Tsui is the only district containing a noticeable number of higher-priced ($$$ and $$$$) restaurants.
- Very few restaurants are categorized as low-price ($).

This suggests that Tsim Sha Tsui may be more capable of supporting premium pricing strategies.

**Average Review Count by Price Segment and District**  
A heatmap was used to analyze customer engagement across different price levels. Notable findings include:
- In Tsim Sha Tsui, higher-priced restaurants ($$$) receive substantially more reviews than medium-priced restaurants ($$).
- Mong Kok's medium-priced restaurants generate the highest average review counts among all observed categories.
- Expensive restaurants do not necessarily attract fewer customers.

**Average Rating by Price Segment and District**  
A second heatmap was used to compare customer satisfaction across price segments.Key observations:
- Higher-priced restaurants generally maintain ratings above 4.0.
- Tsim Sha Tsui's premium restaurants achieve both high ratings and high customer engagement.
- Medium-priced restaurants remain competitive and consistently achieve acceptable ratings across districts.

**Business Insight**  
The results suggest that premium pricing strategies may be more viable in Tsim Sha Tsui, where customers appear willing to engage with higher-priced restaurants. However, medium-price positioning remains the dominant market strategy across Kowloon and represents the most established segment.

## 5.4 Summary of Visualization Findings
The dashboards reveal three major patterns:
1. Mong Kok has the highest competitive intensity, with the largest concentration of strong competitors and customer engagement.
2. Kwun Tong offers a relatively attractive balance between market size and competitive pressure, containing many restaurants but fewer strong competitors.
3. Tsim Sha Tsui demonstrates the strongest support for premium pricing, with higher-priced restaurants achieving both strong ratings and substantial customer engagement.

These findings provide the foundation for the final business recommendations regarding location selection and pricing strategy.

# 6. Business Recommendations
Based on the market analysis, competitor assessment, and pricing evaluation, the recommended district for expansion is **Kwun Tong**, with a **medium-price ($$) positioning strategy**.

### Recommendation 1: Open the New Restaurant in Kwun Tong
The analysis suggests that Kwun Tong offers the most balanced opportunity among the four districts studied.Several factors support this recommendation:
- Kwun Tong contains the largest Japanese restaurant market, with 61 restaurants identified.
- The district demonstrates strong customer demand, generating nearly 15,000 total reviews.
- Despite having the highest restaurant count, only three strong competitors were identified, resulting in a lower concentration of high-performing competitors than Mong Kok.
- Compared with Tsim Sha Tsui, competitive pressure appears less intense while market size remains substantial.

This combination suggests that Kwun Tong may provide sufficient customer demand while reducing direct competition against highly established market leaders.

### Recommendation 2: Adopt a Medium-Price ($$) Positioning Strategy
Pricing analysis indicates that the medium-price segment remains the dominant pricing strategy across Kowloon. Key findings include:
- Most restaurants in Mong Kok and Kwun Tong operate within the medium-price segment.
- Medium-priced restaurants consistently achieve acceptable customer ratings.
- Customer engagement remains strong within this category.
- Premium-priced restaurants are concentrated primarily in Tsim Sha Tsui, indicating that customer willingness to pay higher prices may be location-dependent.

For a new market entrant with limited expansion capital, a medium-price positioning strategy may offer the best balance between customer accessibility and revenue potential.

### Recommendation 3: Prioritize customer satisfaction
The analysis also suggests that competing solely on price is unlikely to provide a sustainable advantage. Many highly rated restaurants achieve strong customer engagement despite charging medium or premium prices. Therefore, management should focus on:
- Food quality and consistency
- Service quality
- Unique menu offerings
- Brand positioning
- Customer experience

These factors are likely to contribute more significantly to long-term success than aggressive discounting.

# 7. Limitations
Several limitations should be considered when interpreting the findings.

### 7.1 Limited Price Information
Price data was available for only 41 out of 176 restaurants (23.3%).As a result, pricing insights should be viewed as directional indicators rather than definitive conclusions.

### 7.2 No Rental Cost Data
The analysis focused on market demand and competition but did not include rental expenses.Since rental costs can vary substantially between districts, incorporating commercial rent data could improve future site-selection decisions.

### 7.3 Customer Reviews as a Proxy for Demand
Review counts were used as an indicator of customer engagement and popularity.However, review activity may not perfectly reflect actual sales performance or profitability.

### 7.4 Limited Geographic Coverage
The study focused on four selected districts in Kowloon and may not represent the entire Japanese restaurant market in Hong Kong.

# Final Conclusion
The analysis indicates that **Kwun Tong represents the most attractive expansion opportunity among the districts examined**, offering a large customer base while facing relatively lower competitive pressure from established high-performing restaurants.Given current market conditions, a **medium-price ($$) Japanese restaurant positioning strategy** is recommended. This approach aligns with prevailing consumer preferences while minimizing the risks associated with entering highly competitive premium markets.Although additional factors such as rental costs and demographic information should be considered before making a final investment decision, the findings provide a data-driven foundation for management's expansion planning.





