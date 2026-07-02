# 🚗 Vehicle Theft Analysis Using SQL

## 📖 Overview

This project analyzes vehicle theft data using SQL to uncover patterns, trends, and high-risk areas. The analysis focuses on identifying the types of vehicles most frequently stolen, theft distribution across regions, and the relationship between vehicle characteristics and theft incidents.

The project demonstrates practical SQL skills through data filtering, aggregation, window functions, and Common Table Expressions (CTEs) to answer real-world business questions.


## 🎯 Problem Statement

Vehicle theft is a growing concern across regions, affecting individuals, businesses, and law enforcement agencies. However, there is limited visibility into:

- Which vehicles are most frequently stolen
- High-risk regions and locations
- Theft trends over time
- The influence of vehicle characteristics such as color, make, and vehicle type

This project aims to uncover insights that can support prevention strategies and informed decision-making.


## 🎯 Objectives

- Identify trends and patterns in vehicle theft.
- Analyze theft distribution by region, vehicle type, and time.
- Detect high-risk categories and locations.
- Apply advanced SQL techniques for data analysis.



## 🗂 Dataset

The dataset contains the following columns:

Column | Description 
vehicle_id | Unique identifier for each vehicle
vehicle_type | Type of vehicle
make_id | Manufacturer ID
model_year | Year the vehicle was manufactured
vehicle_desc | Vehicle description
color | Vehicle color
date_stolen | Date the vehicle was stolen
location_id | Location identifier
make_name | Vehicle manufacturer
make_type | Type of manufacturer
region | Region where the theft occurred
country | Country
population | Population of the region
density | Population density of the region


## 🛠 Tools Used

- SQL
- MySQL
- Git
- GitHub


## 💡 SQL Concepts Demonstrated

- SELECT Statements
- WHERE Clause
- BETWEEN
- IN Operator
- CASE Statements
- Aggregate Functions
- GROUP BY
- ORDER BY
- Window Functions
  - ROW_NUMBER()
  - RANK()
- Common Table Expressions (CTEs)
- Date Functions
- Subqueries


## 📊 Analysis Performed

### Basic Queries

1. Find all vehicles stolen after 2020.
2. Retrieve vehicles stolen in regions with a population greater than 1,000,000.
3. List vehicles that are either Black or White in color.
4. Find vehicles where the model year is between 2015 and 2022.

### Data Classification

5. Classify vehicles into:
   - Old (before 2010)
   - Moderate (2010–2018)
   - New (after 2018)

6. Categorize regions based on population density:
   - Low (<100)
   - Medium (100–500)
   - High (>500)

7. Create a theft status column:
   - Recent Theft
   - Old Theft

### Aggregate & Window Function Analysis

8. Find the total number of vehicles stolen per region.
9. Determine the most stolen vehicle type.
10. Rank regions based on the number of stolen vehicles.
11. Assign row numbers to vehicles stolen within each region.
12. Find the top three most stolen vehicle makes in each region.
13. Calculate the total number of stolen vehicles by date.
14. Show each vehicle along with the average theft count in its region.

### Common Table Expressions (CTEs)

15. Find regions with theft counts above the average.
16. Calculate total thefts per vehicle type and filter those with more than 100 thefts.
17. Find the top region and the most stolen vehicle type within that region.

---

## 📂 Project Structure
Vehicle-Theft-Analysis/
│
├── dataset/
│   └── stolen_vehicles.csv
│
├── sql/
│   ├── basic_queries.sql
│   ├── aggregation.sql
│   ├── window_functions.sql
│   └── cte_queries.sql
│
├── README.md
└── LICENSE


## 📈 Key Insights

- Some regions experience significantly higher rates of vehicle theft than others.
- Certain vehicle types are more frequently targeted.
- Theft patterns vary by location and vehicle characteristics.
- SQL window functions and CTEs provide powerful methods for solving analytical problems efficiently.


## 🚀 Future Improvements

- Build an interactive dashboard using Power BI or Tableau.
- Develop predictive models for identifying high-risk theft locations.
- Create SQL views and stored procedures for reporting.
- Integrate geographical visualization using mapping tools.


## 👤 Author

Elvis

This project was completed as part of my SQL portfolio to demonstrate practical SQL skills in solving real-world business problems through data analysis.


## 📄 License

This project is intended for educational and portfolio purposes.
