# Project 1 : Divvy Trips Data Analysis

## 1. ASK
### **Background :** 
Divvy is a bike-share system with two main customer segments: casual riders and annual members. Financial analysis shows that annual pass holders are significantly more profitable than temporary users. Marketing strategies are shifting from general advertising to more targeted approaches. Marketing managers firmly believe that the key to future growth lies not only in acquiring new customers but, more importantly, in converting existing casual users (who are already familiar with the service) into annual members.

### **Questions :**
- How do casual users and annual members differ in their use of the bike share service?
- What are the main motivations that lead casual users to purchase an annual subscription?
- How can digital media be most effectively leveraged to influence the conversion of these casual users?

### **Objectives :**
- Develop and implement new, targeted marketing strategies aimed at converting casual users into annual members.
- Understand the differences in behavior and usage patterns between casual users and annual members by analyzing historical data.
- Maximize the total number of annual members to increase overall profitability and ensure long-term growth.

## 2. PREPARE
### **Data Source**
**Dataset :** 
```
project/
│
├── raw_data/
│   └── 202301-divvy-tripdata.csv
│   └── 202302-divvy-tripdata.csv
│   └── 202303-divvy-tripdata.csv
│   └── 202304-divvy-tripdata.csv
│   └── 202305-divvy-tripdata.csv
│   └── 202306-divvy-tripdata.csv
│   └── 202307-divvy-tripdata.csv
│   └── 202308-divvy-tripdata.csv
│   └── 202309-divvy-tripdata.csv
│   └── 202310-divvy-tripdata.csv
│   └── 202311-divvy-tripdata.csv
│   └── 202312-divvy-tripdata.csv
│
├── clean_data/
│   └── 202301_divvy_trips_cleaned.csv
│   └── 202302_divvy_trips_cleaned.csv
│   └── 202303_divvy_trips_cleaned.csv
│   └── 202304_divvy_trips_cleaned.csv
│   └── 202305_divvy_trips_cleaned.csv
│   └── 202306_divvy_trips_cleaned.csv
│   └── 202307_divvy_trips_cleaned.csv
│   └── 202308_divvy_trips_cleaned.csv
│   └── 202309_divvy_trips_cleaned.csv
│   └── 202310_divvy_trips_cleaned.csv
│   └── 202311_divvy_trips_cleaned.csv
│   └── 202312_divvy_trips_cleaned.csv
│   └── 2023_divvy_trips_cleaned.csv
```

**Source :** [Divvy Data](https://divvybikes.com/system-data) / [Divvy trip history data](https://divvy-tripdata.s3.amazonaws.com/index.html)

**License :** [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement)

**Data Structure :** 
- key variables: ride_id, rideable_type, started_at, ended_at, start_station_name, start_stattion_id, end_station_name, end_station_id, start_lat, start_lng, end_lat, end_lng, member_casual
- Data type overview: text, datetime, double

## 3. PROCESS
**Data Cleaning Steps:**
Use the "Table Data Import Wizard" in MySQL Workbench to import the data into SQL and rename it to the format "YY-MM_divvy_trips", such as 202301_divvy_trips.
```sql
# Check if ride_id is duplicated; if so, delete the duplicate
SELECT ride_id, COUNT(*)
FROM 202301_divvy_trips
GROUP BY ride_id
HAVING COUNT(ride_id) > 1;
# No duplicates found

# Create a new table with column ride_id and day_of_week
CREATE TABLE 2023_01_divvy_trips_cleaned AS
SELECT 
    *,
    TIMESTAMPDIFF(MINUTE, started_at, ended_at) AS ride_length, # Calculate the ride length
    DAYOFWEEK(started_at) AS day_of_week # Calculate the day of week
FROM 2023_01_divvy_trips
ORDER BY started_at;

# Filtered out invalid rides where ride_length <= 1min and >= 24hrs (1440mins) and remove these data
SELECT *
FROM 202301_divvy_trips_cleaned
WHERE ride_length <= 1 AND ride_length >= 1440;

DELETE FROM 202301_divvy_trips_cleaned
WHERE ride_length <= 1 AND ride_length >= 1440;

# Repeat the steps on each table data
# Combine 12 months of data into one table
CREATE TABLE 2023_divvy_trips_cleaned AS
SELECT * FROM 202301_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202302_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202303_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202304_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202305_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202306_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202307_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202308_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202309_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202310_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202311_divvy_trips_cleaned
UNION ALL
SELECT * FROM 202312_divvy_trips_cleaned;
# 5449,379 rows and 15 columns
# columns ride_length (bigint) and day_of_week (int) added
```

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
Overall, casual riders consistently take longer trips than members, with ride lengths peaking during the summer for both user types.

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
        day_of_week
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
It indicates that casual riders most often ride on weekends, while members’ peak riding days are mostly weekdays, reflecting commuting behavior.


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
Members consistently taking more rides than casual riders across all months. Ride activity for both groups peaks in summer (June–August) and declines during winter months, indicating strong seasonality.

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
Members having higher ride counts on every day. Casual rides peak on weekends, while member rides are more evenly distributed and slightly higher on weekdays, suggesting commuting-related usage.  
You may also view the [R Markdown](R_markdown) for a further analyze report. 

