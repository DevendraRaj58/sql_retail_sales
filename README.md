# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis  
**Level**: Beginner  
**Database**: `p1_retail_db`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `SQL_project1`.
- **Table Creation**: A table named `retail_sales` is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales(transactions_id INT PRIMARY KEY,
						  sale_date DATE,
						  sale_time TIME,
						  customer_id INT,
						  gender VARCHAR(10),
						  age INT,
						  category VARCHAR(25),
						  quantiy INT,
						  price_per_unit FLOAT,
						  cogs FLOAT,
						  total_sale FLOAT  
);
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```sql

-- Data Exploration

-- Calculating total sales and number of customers 
SELECT COUNT(*) AS total_sale FROM retail_sales 

--Finding unique customers and avoiding ambuiguity
SELECT COUNT(DISTINCT customer_id) FROM retail_sales


-- SELECT * FROM retail_sales
-- LIMIT 10  // this displays only 10 rows out of total rows
SELECT COUNT(*) FROM retail_sales

-- Handling NULL values in the table

--Understanding number of null rows in the dataset
SELECT * FROM retail_sales
WHERE 
	transactions_id	IS NULL
	OR 
	sale_date IS NULL
	OR
	sale_time IS NULL	
	OR
	customer_id	IS NULL
	OR
	gender IS NULL	
	OR
	age	IS NULL
	OR
	category IS NULL	
	OR
	quantiy	IS NULL
	OR
	price_per_unit IS NULL	
	OR
	cogs IS NULL	
	OR
	total_sale IS NULL

-- Dropping/Deleting the rows with null values for any column
DELETE FROM retail_sales
WHERE 
	transactions_id	IS NULL
	OR 
	sale_date IS NULL
	OR
	sale_time IS NULL	
	OR
	customer_id	IS NULL
	OR
	gender IS NULL	
	OR
	age	IS NULL
	OR
	category IS NULL	
	OR
	quantiy	IS NULL
	OR
	price_per_unit IS NULL	
	OR
	cogs IS NULL	
	OR
	total_sale IS NULL

	
```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

1. **--Calculating sales on a particular day say '2022-11-05'**:
```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

2. **-- Filtering sales for month Nov-2022 with category 'clothing' and sales more than 10**:
```sql
SELECT * FROM retail_sales
WHERE TO_CHAR(sale_date,'YYYY-MM')='2022-11'
	AND total_sale > 10
	AND LOWER(category)='clothing'
ORDER BY category 
```

3. **--Calculating total sales for each category**:
```sql
SELECT 
	category,
	SUM(total_sale) as net_sale,
	COUNT(*) as total_orders
	FROM retail_sales
GROUP BY category
```

4. **--Analaysing Average age of people purchasing from 'beauty' category **:
```sql
SELECT 
	category,
	ROUND(AVG(age),2) as mean_age 
	FROM retail_sales
	WHERE category='Beauty'
	GROUP BY category
```

5. **--Finding transaction with total_sales greater than 1000**:
```sql
SELECT * FROM retail_sales 
WHERE total_sale> 1000
```

6. **--Analysing number of transaction made by each gender in each category**:
```sql
SELECT category,gender,COUNT(*) as transactions FROM retail_sales
GROUP BY category,gender
ORDER BY category
```

7. **-- Calculate avg sale for each month and find top sales month for each year**:
```sql
SELECT year,month,AVG(mean_sale) FROM
(
	SELECT 
		EXTRACT (YEAR FROM sale_date) as year,
		EXTRACT (MONTH FROM sale_date) as month,
		AVG(total_sale) AS mean_sale,
		RANK() OVER (PARTITION BY EXTRACT (YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
	FROM retail_sales
	GROUP BY year,month
) as t1
WHERE rank=1
GROUP BY year,month
ORDER BY year
```

8. **--Sorting top 5 customers based on total_sale **:
```sql
SELECT customer_id,SUM(total_sale) as per_head_sale FROM retail_sales
GROUP BY customer_id
ORDER BY per_head_sale DESC
LIMIT 5;
```

9. **--Find unique customers who purchased from each category**:
```sql
SELECT category,COUNT(DISTINCT(customer_id)) as total_customers FROM retail_sales
GROUP BY category
ORDER BY total_customers
```

10. **--Creating a new column 'Shift' (Morning,afternoon and evening) and calculating the orders for each shift**:
```sql
WITH hourly_sale
AS
(
SELECT *,
	CASE 
		WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
		WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 and 17 THEN 'Afternoon'
		ELSE 'EVENING'
	END as shift
	FROM retail_sales
)
SELECT shift,
		COUNT(*) as total_orders
FROM hourly_sale
GROUP BY shift
```

## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## How to Use

1. **Clone the Repository**: Clone this project repository from GitHub.
2. **Set Up the Database**: Run the SQL scripts provided in the `database_setup.sql` file to create and populate the database.
3. **Run the Queries**: Use the SQL queries provided in the `analysis_queries.sql` file to perform your analysis.
4. **Explore and Modify**: Feel free to modify the queries to explore different aspects of the dataset or answer additional business questions.


### Connect with me 


- **Twitter**: [Follow krlo. Nahi kro toh duaaon mai yaad rakhna](https://x.com/DevendraRaj58)

- **LinkedIn**: [Connect with me professionally](https://www.linkedin.com/in/devendraraj58)

