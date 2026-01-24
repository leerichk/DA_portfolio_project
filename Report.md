# Project 1: Divvy Trips Data Analysis

## 1. ASK
### **Background :** 
Divvy is a bike-share system with two main customer segments: casual riders and annual members. Financial analysis shows that annual memberships are significantly more profitable than casual riders. Marketing strategies are shifting from general advertising to more targeted approaches. Marketing managers believe that the key to future growth lies not only in acquiring new customers but, more importantly, in converting existing casual riders (who are already familiar with the service) into annual members.

### **Questions :**
- How do ride frequency and duration distributions differ between annual members and casual riders?
- How does seasonality and day-of-week usage vary between the two user groups?
- Can we infer different usage purposes (e.g., commuting vs. leisure) based on peak ride times?
- How can digital media be most effectively leveraged to influence the conversion of these casual users?

### **Objectives :**
- Analysis Goals:
  - Understand the differences in behaviour and usage patterns between casual users and annual members by analysing historical data.
- Business Goals:
  - Develop and implement new, targeted marketing strategies aimed at converting casual riders into annual members.
  - Maximise the total number of annual members to increase overall profitability and ensure long-term growth.

## 2. PREPARE
**Dataset :** 
```
project/
│
└── raw_data/
   └── 202301-divvy-tripdata.csv
   └── 202302-divvy-tripdata.csv
   └── 202303-divvy-tripdata.csv
   └── 202304-divvy-tripdata.csv
   └── 202305-divvy-tripdata.csv
   └── 202306-divvy-tripdata.csv
   └── 202307-divvy-tripdata.csv
   └── 202308-divvy-tripdata.csv
   └── 202309-divvy-tripdata.csv
   └── 202310-divvy-tripdata.csv
   └── 202311-divvy-tripdata.csv
   └── 202312-divvy-tripdata.csv
```

### **Data Source:**
**Source:** [Divvy Data](https://divvybikes.com/system-data) / [Divvy trip history data](https://divvy-tripdata.s3.amazonaws.com/index.html)

**Provider:** The data is first-party data made available by operated by Lyft Bikes and Scooters, LLC

**Scope:** Jan 2023 - Dec 2023 (12 months)

**License:** [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement)



**Data Structure:** 
- Key variables: ride_id, rideable_type, started_at, ended_at, start_station_name, start_stattion_id, end_station_name, end_station_id, start_lat, start_lng, end_lat, end_lng, member_casual
- Data type overview: text, datetime, double

### **Limitations:**
- We cannot track individual user behaviour over time (e.g., we cannot see if a specific casual rider upgraded to a member), as there are no unique User IDs in the dataset. We can only analyse aggregate behavioural trends.
- The dataset lacks pricing information, so we will focus on ride behaviour instead of financial profit. In other words, it is hard to conclude anything related to financials.

## 3. PROCESS
**Data Cleaning Steps:**
Use the "Table Data Import Wizard" in MySQL Workbench to import the data into SQL and rename it to the format "YYMM_divvy_trips", such as 202301_divvy_trips.
<details>
	<summary>**Data Cleaning Code Using SQL**</summary>
	
```sql
# Step 1: Combine all raw monthly tables into one Master Table first
CREATE TABLE 2023_divvy_trips AS
SELECT * FROM 202301-divvy-tripdata
UNION ALL
SELECT * FROM 202302-divvy-tripdata
UNION ALL
SELECT * FROM 202303-divvy-tripdata
UNION ALL
SELECT * FROM 202304-divvy-tripdata
UNION ALL
SELECT * FROM 202305-divvy-tripdata
UNION ALL
SELECT * FROM 202306-divvy-tripdata
UNION ALL
SELECT * FROM 202307-divvy-tripdata
UNION ALL
SELECT * FROM 202308-divvy-tripdata
UNION ALL
SELECT * FROM 202309-divvy-tripdata
UNION ALL
SELECT * FROM 202310-divvy-tripdata
UNION ALL
SELECT * FROM 202311-divvy-tripdata
UNION ALL
SELECT * FROM 202312-divvy-tripdata;
# 5,712,887 rows and 13 columns

# Step 2: Create the Cleaned Table with calculations
CREATE TABLE 2023_divvy_trips_cleaned AS
SELECT 
    *,
    TIMESTAMPDIFF(MINUTE, started_at, ended_at) AS ride_length, # Calculate the ride length
    DAYOFWEEK(started_at) AS day_of_week # Calculate the day of week (Note: 1 = Sunday)
FROM 2023_divvy_trips
ORDER BY started_at;

# Step 3: Check if ride_id is duplicated; if so, delete the duplicate
SELECT ride_id, COUNT(*)
FROM 2023_divvy_trips_cleaned
GROUP BY ride_id
HAVING COUNT(ride_id) > 1;
# No duplicates found


# Step 4: Filtered out invalid rides where ride_length <= 1min and >= 24hrs (1440mins) and remove these data
SELECT *
FROM 2023_divvy_trips_cleaned
WHERE ride_length <= 1 OR ride_length >= 1440;

DELETE FROM 2023_divvy_trips_cleaned
WHERE ride_length <= 1 OR ride_length >= 1440;
# 263,508 results removed

# Step 5: Check for NULLs to understand data quality
SELECT COUNT(*) 
FROM 2023_divvy_trips_cleaned
WHERE start_station_name IS NULL OR end_station_name IS NULL;
# 1,280,658 records found, about 23.5% of the records were missing the station name
# Since these records still contain valid data for time, date, and user-type analysis, I decided to keep them in the dataset.
```
</details>

## 4. ANALYZE
Cleaned data will undergo a simple processing in SQL to have a brief overview.
```sql
# Calculate the average ride length by month and user type
SELECT 
    MONTH(started_at) AS Month,
    member_casual as User_type,
    AVG(ride_length) AS Avg_ride_length
FROM 2023_divvy_trips_cleaned
GROUP BY Month, member_casual
ORDER BY Month, member_casual;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/a5e76de1-673e-4e31-83f0-9d7245585b88" /> \
Overall, casual riders tend to take longer trips compared to members. This suggests that casual riders are gaining more time value per ride. This supports the hypothesis that they are exploring or engaging in leisure riding. In addition, the peak in ride lengths occurs during the summer for both user types.

```sql
# Calculate for each month and user type, the most frequent weekday (mode_weekday) with the highest ride count
# Select the Mode weekday for each month
SELECT
    t.month,
    t.member_casual,
    t.day_of_week AS mode_weekday,
    t.day_count
FROM (
    SELECT
        MONTH(started_at) AS month,
        member_casual,
        day_of_week,
        COUNT(*) AS day_count,
        ROW_NUMBER() OVER ( # Use Window Function to find the weekday with the most count
            PARTITION BY MONTH(started_at), member_casual
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM 2023_divvy_trips_cleaned
    GROUP BY # Count the number of times per weekday
        MONTH(started_at),
        member_casual,
        day_of_week
) AS t
WHERE t.rn = 1 # Filter out the most count
ORDER BY t.member_casual, t.month;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/4ae54071-d034-47c0-8f33-d80a7accff83" /> \
It indicates that casual riders most often ride on weekends, while members’ peak riding days are mostly weekdays, reflecting commuting behaviour.


```sql
# Calculate the monthly ride counts by user type
SELECT 
	MONTH(started_at) AS Month,
    member_casual AS User_type,
    COUNT(*) AS ride_count
FROM 2023_divvy_trips_cleaned
GROUP BY Month, member_casual
ORDER BY Month, member_casual;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/ec48967e-0517-4798-a244-50b9a70d24c8" /> \
Members consistently take more rides than casual riders across all months. Ride activity for both groups peaks in summer (June–August) and declines during winter months, indicating strong seasonality. Marketing campaigns should launch in May/June (before the peak season) to attract non-members before their peak riding period.

```sql
# Calculate weekly ride count for user type
SELECT 
	day_of_week,
    member_casual,
    COUNT(*) AS ride_count
FROM 2023_divvy_trips_cleaned
GROUP BY day_of_week, member_casual
ORDER BY day_of_week, member_casual;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/a2ecd294-4a0e-432e-92a6-8f7106f3b1c6" /> \
Members have higher ride counts on every day. Casual rides peak on weekends, while member rides are more evenly distributed and slightly higher on weekdays, suggesting commuting-related usage. It shows that members are the steady revenue drivers, while casual riders are the primary driver of peak demand.  
You may also view the [R Markdown](R_markdown) for further analysis of the report. 

