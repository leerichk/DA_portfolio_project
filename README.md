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

# 
```


