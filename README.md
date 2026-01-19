## Project 2: Superstore Sales Performance Analysis

### Project Overview
**The Superstore** (a retail proxy dataset) has seen consistent transaction volume, but management needed a deeper understanding of what is actually driving revenue growth.

- **The Goal:** Analyze 4 years of sales data to identify trends in product performance, regional growth, and seasonal demand.
- **The Result:** A comprehensive sales dashboard and a strategic report identifying high-concentration risks in specific products and regions.
- **My Role:** Data Analyst responsible for end-to-end data cleaning, analysis (Excel), and visualization (Tableau).

#### [View Interactive Dashboard on Tableau Public](https://public.tableau.com/app/profile/eric.lee4715/viz/SalesPerformanceAnalysis20152018/Overview?publish=yes)


## Repository Structure
* `Report.md` - The full detailed report including methodology and pivot table analysis.
* `Superstore Sales Dataset.csv` - The raw dataset used for this project.
* `README.md` - Project overview (this file).


## Technical Workflow
1.  **Data Cleaning (Excel):**
    * Standardized currency formats (rounded to 2 decimals).
    * Parsed dates (`Order Date`, `Ship Date`) for time-series analysis.
    * Verified data integrity (0 duplicates, 0 nulls in key fields).
2.  **Analysis (Excel Pivot Tables):**
    * Aggregated sales by Year, Region, and Category to find high-level trends.
3.  **Visualization (Tableau):**
    * Built an interactive dashboard combining Map, Bar, and Line charts to allow for "Drill Down" analysis.
