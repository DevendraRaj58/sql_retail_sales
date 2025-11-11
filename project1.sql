-- SQL Retail Sales Analysis- P1

--Create Table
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

	

-- Data Exploration

-- Calculating total sales and number of customers 
SELECT COUNT(*) AS total_sale FROM retail_sales 

--Finding unique customers and avoiding ambuiguity
SELECT COUNT(DISTINCT customer_id) FROM retail_sales



--Data Analysis

--Understanding sales on a particular day say '2022-11-05'

SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05'

-- Filtering sales for month Nov-2022 with category 'clothing' and sales more than 10
SELECT * FROM retail_sales
WHERE TO_CHAR(sale_date,'YYYY-MM')='2022-11'
	AND total_sale > 10
	AND LOWER(category)='clothing'
ORDER BY category 


--Calculating total sales for each category
SELECT 
	category,
	SUM(total_sale) as net_sale,
	COUNT(*) as total_orders
	FROM retail_sales
GROUP BY category


--Analaysing Average age of people purchasing from 'beauty' category 
SELECT 
	category,
	ROUND(AVG(age),2) as mean_age 
	FROM retail_sales
	WHERE category='Beauty'
	GROUP BY category


--Finding transaction with total_sales greater than 1000
SELECT * FROM retail_sales 
WHERE total_sale> 1000

--Analysing number of transaction made by each gender in each category

SELECT category,gender,COUNT(*) as transactions FROM retail_sales
GROUP BY category,gender
ORDER BY category

-- Calculate avg sale for each month and find top sales month for each year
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


--Sorting top 5 customers based on total_sale
SELECT customer_id,SUM(total_sale) as per_head_sale FROM retail_sales
GROUP BY customer_id
ORDER BY per_head_sale DESC
LIMIT 5;



--Find unique customers who purchased from each category

SELECT category,COUNT(DISTINCT(customer_id)) as total_customers FROM retail_sales
GROUP BY category
ORDER BY total_customers
	

--Creating a new column 'Shift' (Morning,afternoon and evening) and calculating the orders for each shift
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




	