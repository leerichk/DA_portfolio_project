# Project 2: Data Analysis Report of Japanese Restaurant Market in Kowloon

### **Background ：**
I work for a mid-sized restaurant group that is preparing to expand. The group currently only has the funds to open a brand new Japanese restaurant in Kowloon, but management is internally divided on "location" and "pricing strategy."

**The pain point:** Management doesn't want to blindly follow trends and open in highly competitive prime locations with extremely high rents (like Mong Kok or Tsim Sha Tsui), but they're also worried about low foot traffic in less popular areas. They need data to support their decisions.

### **Business Questions:**
1. Which areas in Kowloon have Japanese F&B markets that are already oversaturated and highly rated by competitors, posing the greatest risk to new stores?
2. Which areas have fewer Japanese restaurants, but whose existing restaurants have outstanding average number of reviews (representing demand/traffic) and ratings?
3. How does pricing impact competitiveness? How do different price ranges (affordable, mid-to-high-end) perform in each market segment? Which price range should we avoid direct competition with?

### **Goals:**
- By analyzing the existing Japanese restaurant market landscape in Kowloon using Google Maps data, I identified the "Market Gap".
- Recommend one or two of the most promising Kowloon areas to management as locations for new stores, and suggest corresponding pricing and operational strategies.

### **KPI:**
Based on the limited data we've gathered, I need to redefine how to measure "competitiveness":
- Market Demand: `Reviews_Count`. I assume that regions with higher review counts represent areas with higher potential customer traffic and interest in Japanese cuisine.
- Customer Satisfaction: `Rating`
- Competition: "High-scoring restaurant density" within a specific radius (e.g., the number of restaurants with a rating > 4.2 and > 500 reviews).
