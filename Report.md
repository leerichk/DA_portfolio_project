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









