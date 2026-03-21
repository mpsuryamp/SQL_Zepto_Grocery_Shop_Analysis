# SQL_Zepto_Grocery_Shop_Analysis
Data analysis project using SQL. Using SQL uncovering some dominant buisness questions

# 📊 Zepto Data Analysis (SQL Project)

## 📌 Overview

This project focuses on analyzing product-level data from a retail dataset using SQL on PostgreSQL. The objective is to explore the dataset, clean inconsistencies, and answer key business questions to generate actionable insights. The final outputs include a structured report and a presentation created using Gamma.

---

## 📂 Dataset

* **Source:** Zepto product dataset *(assumed/collected dataset)*
* **Database:** PostgreSQL
* **Description:**
  The dataset contains product-level information such as:

  * Product name and category
  * MRP and discounted price
  * Discount percentage
  * Available quantity and stock status
  * Product weight

---

## 🛠️ Tools & Technologies

* **PostgreSQL** – Data storage and SQL analysis
* **SQL** – Data exploration, cleaning, and business queries
* **Gamma** – Presentation (PPT) creation
* **Documentation Tools** – Report writing

---

## 🔄 Project Steps

### 1. Database Setup

* Created a structured table (`zepto`) with appropriate data types
* Defined a primary key (`sku_id`) for unique product identification 

### 2. Data Exploration

* Checked total number of records
* Reviewed sample data
* Identified null values across columns
* Explored:

  * Unique product categories
  * Stock availability (in-stock vs out-of-stock)
  * Duplicate product names

### 3. Data Cleaning

* Removed invalid records (e.g., products with zero price)
* Converted price values from paise to rupees
* Ensured consistency in numerical fields

### 4. Business Analysis (SQL Queries)

Key business questions answered using SQL:

* Identified **top 10 best-value products** based on discount
* Found **high MRP products that are out of stock**
* Calculated **estimated revenue per category**
* Filtered products with **high price but low discount**
* Determined **top 5 categories with highest average discount**
* Computed **price per gram** to evaluate product value
* Categorized products into **Low, Medium, and Bulk** based on weight
* Measured **total inventory weight per category** 

---

## 📈 Results & Insights

* High discount products provide better value but may not always align with high revenue categories
* Certain high-priced products are frequently out of stock, indicating demand-supply gaps
* Categories with higher average discounts can attract more customers
* Price-per-gram analysis helps identify cost-efficient products
* Inventory distribution varies significantly across categories

---

## ▶️ How to Run

### 1. Set Up PostgreSQL

* Install PostgreSQL and create a new database

### 2. Create Table

* Run the SQL script to create the `zepto` table

### 3. Load Data

* Import dataset into the table (CSV or other format)

### 4. Execute SQL Queries

* Run queries for:

  * Data exploration
  * Cleaning
  * Business insights

### 5. Generate Outputs

* Compile insights into a report
* Create a presentation using Gamma

---

## 📎 Project Deliverables

* SQL Script (data setup + analysis)
* Analytical Report
* Gamma Presentation (PPT)

---

## 🙌 Conclusion

This project highlights strong SQL skills in data exploration, cleaning, and business analysis. It demonstrates the ability to transform raw data into meaningful insights and communicate findings effectively through reports and presentations.

---
