# Project 1 : Divvy Trips Data Analysis

## 1. ASK - Define the Problem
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

## 2. PREPARE — Data Collection and Cleaning
### **Data Source**
**Dataset :** 202301-divvy-tripdata, 202302-divvy-tripdata, 202303-divvy-tripdata, 202304-divvy-tripdata, 202305-divvy-tripdata, 202306-divvy-tripdata, 202307-divvy-tripdata, 202308-divvy-tripdata, 202309-divvy-tripdata, 202310-divvy-tripdata, 202311-divvy-tripdata, 202312-divvy-tripdata

**Source :** [Divvy Data](https://divvybikes.com/system-data)

**License :** [Divvy Data License Agreement](https://divvybikes.com/data-license-agreement)

**Data Structure :** 
- key variables: ride_id, rideable_type, started_at, ended_at, start_station_name, start_stattion_id, end_station_name, end_station_id, start_lat, start_lng, end_lat, end_lng, member_casual
- Data type overview: text, datetime, double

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
```
The data will then undergo further processing, and a brief overview of the information will be provided.

```sql
# Calculate the average ride length on each month for casual riders and members
SELECT 
    MONTH(started_at) AS Month,
    member_casual as User_type,
    AVG(ride_length) AS Avg_ride_length
FROM 2023_divvy_trips_cleaned
GROUP BY Month, member_casual
ORDER BY Month, member_casual;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/a5e76de1-673e-4e31-83f0-9d7245585b88" />

```sql
# Calculate the monthly usage for each user type and the weekday
# Select the Mode weekday for each month
SELECT
    t.month,
    t.member_casual,
    t.weekday AS mode_weekday,
    t.day_count
FROM (
    SELECT
        MONTH(started_at) AS month,
        member_casual,
        WEEKDAY(started_at) AS weekday,
        COUNT(*) AS day_count,
        ROW_NUMBER() OVER ( # Use Window Function to find the weekday with the most count
            PARTITION BY MONTH(started_at), member_casual
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM 2023_divvy_trips_cleaned
    GROUP BY # Count the number of times per weekday
        MONTH(started_at),
        member_casual,
        WEEKDAY(started_at)
) AS t
WHERE t.rn = 1 # Filter out the most count
ORDER BY t.member_casual, t.month;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/65e7b387-f33a-44b5-8753-dd9539f1cf82" />

```sql
# Calculate monthly ride count for casual riders and members
SELECT 
	MONTH(started_at) AS Month,
    member_casual AS User_type,
    COUNT(*) AS ride_count
FROM 2023_divvy_trips_cleaned
GROUP BY Month, member_casual
ORDER BY Month, member_casual;
```
<img width="297" height="412" alt="image" src="https://github.com/user-attachments/assets/ec48967e-0517-4798-a244-50b9a70d24c8" />


