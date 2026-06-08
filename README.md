# swiggy-market-performance-analytics
An end-to-end relational database and Power BI pipeline analyzing Swiggy's zonal restaurant and menu catalog structures.



# Swiggy Market Analytics: Zonal Restaurant & Menu Performance Pipeline

## 📌 What is this project?
Instead of just working on perfectly clean datasets from textbooks, I wanted to build something that mirrors how real food delivery platforms (like Swiggy) handle their data behind the scenes. 

This project takes raw, messy marketplace data, cleans it up, loads it into a relational MySQL database, and links it to Power BI to build an interactive dashboard tracking real business KPIs.

## 🛠️ The Tech I Used
- **Database:** MySQL Core (Writing relational joins, grouping data, and pattern filtering)
- **Data Visuals:** Microsoft Power BI (Building clean, interactive dashboards)
- **Data Cleanup:** Standard Excel/CSV parsing to fix messy text inputs

## 🔍 The Questions I Answered Using SQL
I wrote a specific SQL script to pull out actual business insights from the tables:
1. **Top 5 Rated Spots:** Figured out which restaurants have the absolute best customer ratings and review volumes combined.
2. **Average Order Cost:** Calculated exactly how much a typical "meal for two" costs across different food categories.
3. **Menu Variety Tracker:** Used text pattern matching (`LIKE` operators) to isolate which restaurants offer mixed/multi-cuisine menus versus specialized menus.
4. **The Ultimate Join:** Connected the master restaurant table directly to the menu item catalog table to find the single most expensive premium item available on the platform.

## 📊 The Dashboard Layer
If you load the `.pbix` file, you can play around with the active dashboard filters—specifically looking at localized zones like the College Road area in Nashik to see how pricing patterns shift by neighborhood.
