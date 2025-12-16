# Project 1: Divvy Trips Data Analysis
## Project Overview
**Divvy** is a bike share system in Chicago and Evanston, providing a convenient and affordable transportation option. Riders can unlock bikes from one station and return them to any other station in the system. The company has two user segments: **Casual Riders** (pay-per-ride) and **Annual Members** (subscription).

* **The Business Problem:** Annual members are significantly more profitable than casual riders.
* **The Goal:** Design marketing strategies to convert casual riders into annual members.
* **My Role:** Junior Data Analyst responsible for analyzing 12 months of trip data to identify behavioral trends.

---

## Repository Structure
* `Report.md` - Definition of the business task and data limitations, and SQL scripts used to merge and clean the 5.7 million row dataset.
* `divvy_trips.Rmd` - R Markdown file containing the analysis code and visualizations.
* `divvy_trips.html` - The full interactive report generated from R Markdown ( you may Download to view).

---

## Tech Stack & Workflow
1.  **SQL (MySQL):** Used for heavy lifting—merging 12 monthly CSVs and performing initial cleaning (removing duplicates and nulls).
2.  **R (RStudio):** Used for exploratory data analysis (EDA) and creating visualizations (`ggplot2`).
3.  **Markdown:** Used for reporting final insights.
