## Project 2: Analysis of Japanese Restaurant Market in Kowloon

**Analysis tools:** Python (Pandas, Requests) + Google Places API + Tableau Public  

### 1. Executive Summary

#### 1.1 Context
This project simulates the expansion decision of a restaurant group. The group plans to open a new Japanese restaurant in Kowloon, but faces the risks of high rents and overheated competition in the core business district. This project uses the Google Places API to collect real reputation, ratings and price data of 256 Japanese restaurants in four major business districts in Kowloon (Tsim Sha Tsui, Mong Kok, Kwun Tong and Sham Shui Po), and sets a "density of strong competitors" as a KPI, aiming to identify high-potential, low-defense markets and the optimal pricing range through data.

#### 1.2 Key Findings
Analysis using Python and Tableau yielded the following three core insights:

1. **The saturation trap in Mong Kok and the fiercely competitive market in Tsim Sha Tsui:** Tsim Sha Tsui ranks first in both the number of restaurants (95) and the total number of reviews (23,837), with an average rating as high as 4.22, making it a mature and highly competitive market dominated by established leaders. While Mong Kok ranks second in terms of the number of restaurants (77), its "density of strong competitors" is as high as 7.79% (the highest among the four districts), indicating that new restaurants in Mong Kok face the greatest risk of intense direct competition.
2. **Kwun Tong exhibits the strongest potential market space:** Unlike Sham Shui Po, where market activity is extremely low (only 4,288 reviews), Kwun Tong boasts stable market demand (14,116 reviews). However, its "density of strong competitors" is the lowest among the four districts, at only 1.82% (only one restaurant in the entire district meets the criteria for high ratings and popularity). This indicates that Kwun Tong has ample customer traffic, but lacks dominant, high-quality Japanese brands in the market, making its defenses extremely weak.
3. 
4. **`$$$` (slightly expensive) price range represents the "price-performance sweet spot":** The pricing strategy yielded counterintuitive results. The `$ (cheap)` segment performed poorly (only 1 restaurant, rating 3.50), while the mainstream `$$ (medium)` segment was fiercely competitive (51 restaurants, average rating only 4.00). Conversely, the `$$ (slightly expensive)` segment, although only 6 restaurants existed, boasted an average of 653.5 reviews per restaurant (highest across all price ranges) and maintained a high satisfaction rating of 4.20, reflecting a willingness among diners in the area to upgrade their spending.

#### 1.3 Recommendations
Based on the analysis, the following specific action recommendations are made to management:
- **【Site selection decision】** Avoiding Mong Kok (highest competition density) and Tsim Sha Tsui (saturated market), the new store will be located in the **Kwun Tong District**. By leveraging the large customer base and the "few strong competitors" in this area, the brand aims to quickly establish itself as a leading brand in the region.
- **【Positioning and pricing】** Abandon the fiercely competitive market of affordable or mid-range restaurants. The new restaurant should be positioned as a refined Japanese restaurant (such as a high-quality izakaya or a specialty omakase) with a focus on quality, catering to business and young customers in the Kwun Tong area who are willing to pay a premium for quality.
- **【Operational risks】** Data strongly suggests that `$ (cheap)` cannot gain traction and a good reputation in the existing market. Regardless of the final location, I do not recommend using "extremely low-priced fast food" as the Group's market entry point.
