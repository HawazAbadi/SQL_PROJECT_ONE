
USE SQL_PROJECT_ONE
GO
CREATE DATABASE SQL_PROJECT_ONE

--CREATE TABLE SQL Retail_Sales
--	(
--	transactions_id	INT PRIMARY KEY,
--	sale_date DATE,	
--	sale_time time, 	
--	customer_id	INT,
--	gender VARCHAR (15),
--	age	INT,
--	category VARCHAR (15),
--	quantiy INT,	
--	price_per_unit FLOAT,	
--	cogs FLOAT,
--	total_sale FLOAT
--	);

USE SQL_PROJECT_ONE;
GO

-- Show first 10 rows
SELECT TOP 10 *
FROM dbo.Retail_Sales;

-- Count total rows
SELECT COUNT(*)
FROM dbo.Retail_Sales;

-- Find missing transaction IDs
SELECT *
FROM dbo.Retail_Sales
WHERE transactions_id IS NULL;

SELECT *
FROM dbo.Retail_Sales
WHERE transactions_id IS NULL
     OR
	 sale_date IS NULL
	 OR
	 sale_time IS NULL
	 OR
	 gender IS NULL
	 OR
	 category IS NULL
	 OR
	 quantity IS NULL
	 OR
	 cogs IS NULL
	 OR 
	 total_sale IS NULL;


DELETE Retail_Sales
WHERE 
     transactions_id IS NULL
     OR
	 sale_date IS NULL
	 OR
	 sale_time IS NULL
	 OR
	 gender IS NULL
	 OR
	 category IS NULL
	 OR
	 quantity IS NULL
	 OR
	 cogs IS NULL
	 OR 
	 total_sale IS NULL;


-- DATA EXPLORATION
-- HOW MANY SALES WE HAVE?
SELECT COUNT(*) AS total_sales FROM dbo.Retail_Sales

-- HOW MANY CUSTOMERS WE HAVE?
SELECT COUNT(customer_id) AS total_sales FROM dbo.Retail_Sales

-- HOW MANY UNIQUE CUSTOMERS WE HAVE?
SELECT COUNT(DISTINCT customer_id) AS total_sales FROM dbo.Retail_Sales

-- HOW MANY CATEGORY WE HAVE?
SELECT COUNT(DISTINCT category) FROM dbo.Retail_Sales


-- DATA ANALYSIS AND BUSINESS KEY PROBLEMS AND ANSWERS

--Q.1 Write a SQL query to retrieve all columns for sales made on 2022-11-05
SELECT * 
FROM Retail_Sales
WHERE sale_date = '2022-11-05';


 -- Q.2 Write a SQL query to retrieve all transactions where the category 
 -- is 'Clothing' and the quantity sold is more than 10 in the month of November 2022.

SELECT *
FROM dbo.Retail_Sales
WHERE category = 'Clothing'
  AND YEAR(sale_date) = 2022
  AND MONTH(sale_date) = 11
  AND quantity >= 4;




-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT 
    category,
    SUM(total_sale) AS net_sale,       -- total revenue per category
    COUNT(*) AS total_orders           -- total number of transactions per category
FROM dbo.Retail_Sales
GROUP BY category;
  

--Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT 
     ROUND(AVG(AGE), 2) AS AVG_AGE
FROM Retail_Sales
WHERE category = 'Beauty'

--Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT *
FROM Retail_Sales
WHERE total_sale > 1000;

--Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT
    category,
    gender,
    COUNT(transactions_id) AS total_transactions
FROM dbo.Retail_Sales
GROUP BY category, gender
ORDER BY category, gender;

--Q.7 Write a SQL query to find the total sales by each month. Find out the best-selling month in each year.
SELECT
    YEAR(sale_date) AS sales_year,
    MONTH(sale_date) AS sales_month,
    SUM(total_sale) AS total_sales
FROM dbo.Retail_Sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sales_year, sales_month;

--Q.8 Write a SQL query to calculate the average sale for each category.
SELECT
    category,
    AVG(total_sale) AS avg_sale
FROM dbo.Retail_Sales
GROUP BY category
ORDER BY avg_sale DESC;
-- Q.9 Write a SQL query to find the top 5 customers based on who purchased items from each category.

-- Top 5 customers by total sales
SELECT TOP 5
    customer_id,
    SUM(total_sale) AS total_sales
FROM dbo.Retail_Sales
GROUP BY customer_id
ORDER BY total_sales DESC;


--Q.10 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM dbo.Retail_Sales
GROUP BY category
ORDER BY unique_customers DESC;



--Q.11 Write a SQL query to create each shift and number of orders
--(Example: Morning <12, Afternoon between 12 & 17, Evening >17).
-- Q11. Create each shift and number of orders
-- Morning:  hour < 12
-- Afternoon: hour between 12 and 17
-- Evening:  hour > 17

SELECT
    CASE 
        WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift_name,
    COUNT(*) AS total_orders
FROM dbo.Retail_Sales
GROUP BY
    CASE 
        WHEN DATEPART(HOUR, sale_time) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END
ORDER BY total_orders DESC;

-- END OF PROJECT ONE 