# 1. Problem Definition
## 1.1 Background
A mid-sized restaurant group is considering expansion by opening a new Japanese restaurant in Kowloon. However, due to financial limitations, the company can only afford to open one new restaurant for now.

Management is debating two important strategic questions:
1. What is the most suitable district in Kowloon for opening a new Japanese restaurant?
2. What pricing strategy should be adopted to optimize business performance?

Although popular districts like Mong Kok and Tsim Sha Tsui have high customer traffic, they are also highly competitive and expensive in terms of rental. Conversely, less popular districts may have lower costs, but they might lack sufficient customer demand. In order to minimize investment risks, the management team needs data-based insights instead of just relying on intuition or market trends.

## 1.2 Business Question
**What is the optimal location and pricing strategy for a new Japanese restaurant in Kowloon?**

In order to address the primary business question, I will explore the following aspects:

### **Location Analysis**
- What are the districts in Kowloon with the highest number of Japanese restaurants?
- How does the restaurant density vary across different areas?
- Does a high level of competition in a district necessarily mean better market opportunities?

### **Pricing Analysis**
- What is the typical price range for Japanese restaurants in Kowloon?
- Is there a relationship between the pricing level and the popularity or customer ratings of the restaurants?

## 1.3 Goal
The objective of this analysis is to derive data-based recommendations on:
1. The optimal district in Kowloon for opening a new Japanese restaurant.
2. The optimal pricing strategy for market entry.
3. Market gaps that could offer a competitive advantage.

# 2. Data Collection and Organization
## 2.1 Data Collection
For the purpose of location and pricing analysis, I have collected restaurant data directly from the Google Places API, rather than using static data from public data repositories. This decision was made to ensure that the analysis is based on the most current market and customer opinions at the time of data collection. The Google Places API offers real-time business data, including restaurant names, ratings, number of reviews, locations, and other relevant data for market analysis.

## 2.2 Data Source
**Source:** Google Places API (Nearby Search)API  
**Endpoint:** `https://maps.googleapis.com/maps/api/place/nearbysearch/json`

## 2.3 Data Collection Methodology
To improve geographic coverage and reduce sampling bias, we established multiple scanning points in four major districts in Kowloon:

| **Tsim Sha Tsui** | **Mong Kok** | **Kwun Tong** | **Sham Shui Po** |
| ------------- | ------------- | ------------- | ------------- |
| Harbour City | Langham Place | APM | V Walk |
| The ONE | Pioneer Centre | Kwun Tong Business Area | Dragon Centre |
| K11 | MOKO | Tsui Ping | Apliu Street |
| East Tsim Sha Tsui | Sino Centre | Yue Man Centre | Mei Ho House|

Each scanning point was queried separately using the Nearby Search API. Results across all locations were then combined and duplicate records were removed where necessary.

Due to time and API quota constraints, the study focused on four representative districts in Kowloon, covering commercial and residential market characteristics.

## 2.4 Data Collection Result
A total of 177 Japanese restaurants were identified across the selected Kowloon districts. The collected data was exported into a CSV file for further cleaning, transformation and analysis.

## 2.5 Data Reliability
I have selected the Google Places API as the data source. It is one of the most widely used location intelligence platforms, collecting data from business owners, Google Maps users, and customer reviews.

Advantages of this data source include:
- Frequently updated business information
- Large volume of user-generated reviews
- Wide geographic coverage
- Standardized data structure for analysis

However, several limitations should be acknowledged:
- Ratings may be influenced by self-selection bias, as customers with strong opinions are more likely to leave reviews.
- Some restaurants may have a limited number of reviews, which could affect the reliability of their ratings.
- Nearby Search results depend on the search radius and scanning locations, and may not cover all Japanese restaurants operating in Kowloon.
- Rental costs, revenue, and foot traffic data are not available through the API and therefore cannot be directly analyzed.

The dataset was deemed suitable for exploratory analysis aimed at identifying:
- Competitive intensity by district
- Distribution of restaurant pricing levels
- Customer rating patterns
- Potential market opportunities for a new Japanese restaurant in Kowloon

# 3. Data Cleaning and Preparation
Before conducting any analysis, the dataset was examined to identify missing values, data consistency issues, and unusual distributions that could affect the reliability of the results. The dataset contained 177 Japanese restaurants and 8 variables, including district, restaurant name, rating, review count, pricing information, and geographic coordinates.

## 3.1 Missing Values Summary
| **Column** | **Missing Values** |
| --- | --- |
| Rating | 1 |
| Price_Level | 136 |
| Other Fields | 0 |

The assessment revealed two data quality issues:
1. One missing value in the Rating field.
2. A large number of missing values in the Price_Level field.

### 3.1.1 Rating Field
The Rating variable contained only one missing observation, representing approximately 0.56% of the dataset. Since customer ratings play an important role in subsequent analyses and the missing proportion was negligible, the affected record was removed from the dataset.  

`df = df.dropna(subset=['Rating'])`  

After removal, 176 valid observations remained.

### 3.1.2 Price Level
The Price_Level field contained 136 missing values, accounting for approximately 76.8% of all records. Further investigation suggested that many restaurants on Google Maps do not provide pricing information, especially smaller independent restaurants and newly established businesses. Removing these observations would significantly reduce the available sample size and introduce unnecessary bias into the analysis. Therefore, missing values ​​were retained and classified as "Unknown".    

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
I found that the restaurant rating distribution is between 2.6 and 5.0 through descriptive statistics. This is consistent with the general behavior of customers when leaving reviews on Google Maps. I observed that the distribution of the Reviews_Count variable is highly right-skewed. There are a few well-known restaurants with thousands of reviews, while many small restaurants have a relatively low number of reviews. Although the distribution is not uniform, it is a reflection of the real market situation, not a data quality issue. Therefore, no outlier removal was performed.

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
- The number of Japanese restaurants is highest in Kwun Tong and Mong Kok. This suggests that the market is very developed and competitive.
- The total number of reviews is highest in Mong Kok. This suggests that there is a high level of customer engagement.
- The average rating is highest in Tsim Sha Tsui (4.35). This suggests that although the number of restaurants is lower than in Kwun Tong and Mong Kok, customer satisfaction is generally higher.
- The number of Japanese restaurants is much lower in Sham Shui Po, and the number of reviews is much lower.

### 4.1.2 Business Implications
The results indicate that the market is very saturated in Mong Kok and Kwun Tong with many competitors. In contrast, Sham Shui Po appears to be relatively underdeveloped. However, the low number of reviews may suggest low customer engagement. Tsim Sha Tsui is an interesting case where customer satisfaction is high, but the market size is not as large. It is worth further exploration.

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
- Restaurants in the $$$ category also have the highest average review counts.

### 4.2.2 Business Implications
A preliminary pattern suggests that customers may prefer a premium dining experience.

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
- Kwun Tong has the highest number of restaurants but a relatively lower density of strong competitors.
- No strong competitors were found in Sham Shui Po.

### 4.3.2 Business Implications
Entering Mong Kok may require direct competition with several well-known restaurants.

Kwun Tong may offer a more balanced environment, combining significant market presence with relatively lower concentrations of strong competitors.

Sham Shui Po faces the least competitive pressure, but limited customer engagement indicators suggest potential demand constraints.

# 5. Data Visualization and Insights
To transform the cleaned dataset into actionable business insights, three interactive dashboards were developed using Tableau. Each dashboard focuses on a different aspect of the market: overall market conditions, competitive landscape, and pricing strategy.

## 5.1 Dashboard 1: Market Overview
<img width="1516" height="874" alt="image" src="/dashboard/market_overview.jpg" />

The Market Overview dashboard provides a high-level summary of the Japanese restaurant market in Kowloon.

**Key Metrics**  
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
A scatter plot was used to examine the relationship between customer satisfaction (rating) and customer engagement (review count). Key observations include:
- Most restaurants have ratings between 3.8 and 4.6.
- Review counts are highly skewed, with a few well-known restaurants having over 1,000 reviews.
- High ratings do not always correspond to high review volumes.
- Several restaurants have high ratings but relatively low review counts, suggesting they are potential "hidden gems" with growth opportunities.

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
<img width="1516" height="874" alt="image" src="/dashboard/competitor_analysis.jpg" />

The second dashboard focuses on evaluating competitive intensity across districts.

**Rating Distribution Heatmap**  
A heatmap was used to visualize the number of restaurants within each rating category across districts. Key findings:
- Tsim Sha Tsui is the district with the highest concentration of restaurants rated 4.0 or above.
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
Strong competitors are highlighted in red on the map. This visualization shows:
- Strong competitors cluster around major commercial and shopping areas.
- There are multiple close competitors in Mong Kok.
- Tsim Sha Tsui also has several quality restaurants concentrated in a relatively small area.
- Although Kwun Tong has the most restaurants, it has fewer strong competitors.

**Business Insight**  
Mong Kok appears to be the most competitive district due to the presence of multiple established and highly reviewed restaurants. In contrast, despite the large number of restaurants in Kwun Tong, the concentration of strong competitors is low, indicating potential market opportunities.

## 5.3 Dashboard 3: Pricing Strategy Analysis
<img width="1516" height="874" alt="image" src="/dashboard/pricing_strategy.jpg" />

The final dashboard examines the relationship between price positioning and customer response.

**Data Limitation**  
Price information was available for only 41 of the 176 restaurants collected from Google Places API. Therefore, pricing-related findings should be interpreted as indicative rather than conclusive.

**Price Segment Distribution**  
A stacked bar chart was used to compare the number of restaurants across different price segments. Key observations:
- Most restaurants in Mong Kok and Kwun Tong are positioned within the medium-price ($$) segment.
- Tsim Sha Tsui is the only district containing a noticeable number of higher-priced ($$$ and $$$$) restaurants.
- Very few restaurants are categorized as cheap-price ($).

This suggests that Tsim Sha Tsui may be more capable of supporting premium pricing strategies.

**Average Review Count by Price Segment and District**  
A heatmap was used to analyze customer engagement across different price levels. Notable findings include:
- In Tsim Sha Tsui, higher-priced restaurants ($$$) receive significantly more reviews than medium-priced restaurants ($$).
- Mong Kok's medium-priced restaurants generate the highest average review counts among all observed categories.
- Expensive restaurants do not necessarily attract fewer customers.

**Average Rating by Price Segment and District**  
A second heatmap was used to compare customer satisfaction across price segments. Key observations:
- Higher-priced restaurants generally maintain ratings above 4.0.
- Tsim Sha Tsui's premium restaurants receive both high ratings and high customer engagement.
- Medium-priced restaurants remain competitive and consistently receive acceptable ratings across districts.

**Business Insight**  
The results suggest that premium pricing strategies may be more viable in Tsim Sha Tsui, where customers appear willing to engage with higher-priced restaurants. However, medium-price positioning remains the dominant market strategy across Kowloon and represents the most mature market segment.

## 5.4 Summary of Visualization Findings
The dashboards reveal three major patterns:
1. Mong Kok has the highest competitive intensity, with the largest concentration of strong competitors and customer engagement.
2. Kwun Tong offers a relatively attractive balance between market size and competitive pressure, containing many restaurants but fewer strong competitors.
3. Tsim Sha Tsui demonstrates the strongest support for premium pricing, with higher-priced restaurants receiving both strong ratings and significant customer engagement.

These findings provide the foundation for the final business recommendations regarding location selection and pricing strategy.

# 6. Business Recommendations
After analyzing the market, evaluating competitors, and assessing pricing, I recommend opening a new restaurant in **Kwun Tong** with a **medium-price ($$)** positioning strategy.

### Recommendation 1: Open the new restaurant in Kwun Tong
The analysis indicates that Kwun Tong is the most balanced option among the four districts. Here are some reasons for this recommendation:
- The largest Japanese restaurant market is in Kwun Tong, with 61 restaurants found.
- There is strong customer demand in Kwun Tong, with nearly 15,000 total reviews.
- Although the number of restaurants is the highest, only three strong competitors were found. This means that the concentration of strong competitors is lower than in Mong Kok.
- The competitive pressure in Kwun Tong seems lower than in Tsim Sha Tsui, but the market size is still large.

This combination of factors suggests that there is enough customer demand in Kwun Tong, and there is less direct competition with market leaders.

### Recommendation 2: Adopt a Medium-Price ($$) Positioning Strategy
Pricing analysis shows that the medium-price strategy is still the most popular pricing strategy in Kowloon. Here are some key findings:
- In Mong Kok and Kwun Tong, most restaurants are in the medium-price segment.
- The customer reviews for medium-price restaurants are generally positive.
- Customer engagement is still high at this price level.
- Premium-priced restaurants are mainly located in Tsim Sha Tsui. This suggests that customer willingness to pay a higher price may depend on the location.

For a new market entrant with limited funds for expansion, a medium-price positioning strategy may be the best option to balance customer accessibility and potential profitability.

### Recommendation 3: Focus on Customer Satisfaction
The analysis also indicates that it is unlikely to gain a competitive advantage by focusing on price alone. Many highly rated restaurants can achieve high customer engagement even if they charge medium or premium prices. So, management should focus on:
- Food quality and consistency
- Service quality
- Specialty menus
- Brand positioning
- Customer experience

These factors are likely to have a greater impact on long-term success than aggressive discounting.

# 7. Limitations
There are several limitations to consider when interpreting the results.

### 7.1 Limited Price Information
Only 41 out of 176 restaurants (23.3%) provided price information. Therefore, the insights on pricing should be viewed as a directional indicator, not a definitive conclusion.

### 7.2 No Rental Cost Data
The analysis focused on market demand and competition but did not include rental expenses. The rental cost can be very different in different districts. It would be helpful to include commercial rental data for future site selection decisions.

### 7.3 Customer Reviews as a Substitute Indicator of Demand
Review counts were used as an indicator of customer engagement and popularity. However, the activity of customer reviews may not fully reflect the actual sales or profitability.

### 7.4 Limited Geographic Coverage
The study focused on four selected districts in Kowloon. It may not be representative of the whole Japanese restaurant market in Hong Kong.

# Conclusion
The analysis suggests that **Kwun Tong is the most attractive expansion opportunity among the districts**. It has a large customer base, but the competitive pressure from existing strong restaurants is relatively low. I recommend a **medium-price ($$) Japanese restaurant positioning strategy** based on the current market situation. This strategy matches the current consumer preference and reduces the risk of entering a highly competitive premium market. While there are other factors to consider, such as rental costs and demographic information, before making the final investment decision, this findings provide a data-driven foundation for management's expansion planning.
