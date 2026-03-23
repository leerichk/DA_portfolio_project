# Data Analysis of Divvy Trips in 2023

## 1. Introduction
This report analyzes Divvy’s Trip data for 2023 to understand user behavior and usage patterns.

## 2. Data Preparation
The data has been pre-processed in SQL. All trips shorter than 60 seconds (which could be spurious starts or users attempting to re-park their bikes for safety) 
and trips longer than 24 hours (which could be lost or stolen) are removed.

## 3. Analyze
<img width="921" height="122" alt="image" src="https://github.com/user-attachments/assets/e884deb9-3241-41e8-891a-8bd7224e0c3f" />

The average ride length for casual riders is 20 mins, which is longer than the 12 mins for members. Additionally, the median ride length for casual riders is 12 mins, 
which is also longer than the 8 mins for members.




<img width="921" height="509" alt="image" src="https://github.com/user-attachments/assets/88a38a85-938e-4019-8c3b-a5743a072dce" />

Most casual riders prefer to ride on weekends, particularly on Saturday, with a total of 392,622 rides. On the other hand, most members prefer to ride on Thursday, with a total of 559,914 rides.




<img width="921" height="456" alt="image" src="https://github.com/user-attachments/assets/120370d5-94f6-475d-959c-741bbab943eb" />

During the summer, both casual riders and members experienced their peak ride count. Casual riders logged 316,754 rides in July, while members recorded 440,303 rides in August.




<img width="921" height="295" alt="image" src="https://github.com/user-attachments/assets/c933a54c-e187-486a-a104-c106433823d0" />

Most casual riders begin their journey from Streeter Dr and Grand Ave, while most members start from Kingsbury St and Kinzie St.




<img width="921" height="294" alt="image" src="https://github.com/user-attachments/assets/f5214465-f0c3-48b6-be70-7da7cd243ab4" />

Most casual riders conclude their ride at Streeter Dr and Grand Ave, while most members finish at Clinton St and Washington Blvd.


## 4. Visualizations
### 4.1 Ride count by weekday
<img width="921" height="494" alt="image" src="https://github.com/user-attachments/assets/7446d908-372a-40fc-aa14-142dbe47fb6f" />

### 4.2 Ride count by month
<img width="921" height="488" alt="image" src="https://github.com/user-attachments/assets/70ffe2a6-cec6-4d78-8698-0b181986243a" />

### 4.3 Average Ride Lnegth by Weekday
<img width="921" height="492" alt="image" src="https://github.com/user-attachments/assets/842212c6-0fbc-4784-b507-40cca18325b5" />

### 4.4 Average Ride Length by Month
<img width="921" height="489" alt="image" src="https://github.com/user-attachments/assets/7665e2e7-2046-45bc-9fac-eb2e0fe84ea5" />

### 4.5 Hour-of-day usage pattern
<img width="921" height="485" alt="image" src="https://github.com/user-attachments/assets/0873eb8c-47bd-4b65-835f-3c6b86670d54" />

### 4.6 Top 5 popular stations
<img width="921" height="482" alt="image" src="https://github.com/user-attachments/assets/97868b0b-5304-4c48-b505-028f0b30e547" />
<img width="921" height="480" alt="image" src="https://github.com/user-attachments/assets/c2588169-8a88-4eeb-b95c-96aa375f1abf" />
<img width="921" height="482" alt="image" src="https://github.com/user-attachments/assets/83ed2762-dd08-4c92-b2f6-b01d5e712bab" />

## 5. Key Insights
- Members generally ride more frequently but shorter trips.
- Causal riders tend to ride longer trips, especially on weekends.
- The busiest months are typically summer. July is the month with the most casual riders, while August is the month with the most members.
- Members’ commuting patterns peak at 8 am and 5 pm, with a preference for stations in business districts.
- Casual riders peak during afternoons and weekends, suggesting leisure usage.

## 6. Conclusion
From the results, members prefer efficiency and routine. Their usage peaks aligning with work/school hours. Also, they ride more frequently 
but take shorter rides. This suggests they are using bikes for specific errands where speed is prioritized over sightseeing. On the other hand, 
casual riders seem to be explorers. Their usage peaks during the afternoon and weekends, indicating they are using bikes for fun or tourism 
rather than commuting. Without the pressure of getting to work, they are likely enjoying the rides or riding with groups. Both of them have 
huge usage in the summer, which correlates with peak vacation time. Therefore, members use the system as a transportation tool, while casual 
riders use it as a leisure activity.


Based on the behavioral differences, the motivation to upgrade is likely triggered when a casual rider’s needs shift from leisure to utility.


First, if a casual rider begins to use the bike more frequently, the “pay-per-ride” cost quickly exceeds the cost of an annual membership. 
Second, casual riders often have to interact with payment portals for every ride. An annual membership offers a “grab-and-go” experience. 
They may consider purchasing a subscription because of the “frictionless convenience”. The motivation here is saving time, not just money. 
Third, a casual rider may go to work/school by bike once. If they realize it is faster or more enjoyable than public transport or driving, 
this specific experience is the strongest trigger for conversion.


To achieve the business of converting casual riders into members. Marketing should focus on the utility of the bike, and there are two strategies.


1. Targeting strategy: Since casuals peak on weekends, place advertisements near popular bike stations on Saturdays and Sundays,
   for example, Streeter Dr & Grand Ave, where the top 5 popular places are near the tourist attraction. It directly reaching a target
   audience in a specific geographic location can effectively improve conversion rates. Launching the most aggressive promotion in late July is
   another suggestion. As casual riders hit their usage peak, push the message that “August is for commuting,” transitioning them into the Member peak season.

2. Content strategy: Let’s assume casual riders already know that cycling is fun; however, they don’t realize how practical cycling
   to work is. Creative media can be used to demonstrate that cycling is several times faster than getting stuck in traffic at 5 p.m.
   In addition, a summer offer can be promoted in mid-July. Hook them when their usage is highest, then use social media in August to convert
   them to members in preparation for the start of the school year in September or work season.


To conclude, in order to convert casual riders into members, marketing should emphasize the bike’s utility. Strategies include targeting ads near bike paths on weekends and promoting cycling as a practical commuting option.

