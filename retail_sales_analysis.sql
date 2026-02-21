CREATE TABLE retail_sales(
	      				transactions_id	INT PRIMARY KEY,	
					 	sale_date DATE,
					 	sale_time TIME, 	
						 customer_id INT,
					 	gender VARCHAR(20),
					 	age INT,	
					 	category VARCHAR(20),
					 	quantiy INT,	
					 	price_per_unit FLOAT, 	
					 	cogs FLOAT,	
					 	total_sale FLOAT
						);
SELECT * FROM retail_sales;
SELECT COUNT(transactions_id) FROM retail_sales;

--- Data Cleaning
SELECT * FROM retail_sales 
WHERE 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	category IS Null
	OR
	Quantiy IS NULL
	OR
	Price_per_unit IS NULL
	OR
	Cogs IS NULL
	OR
	total_sale IS NULL;
	
DELETE FROM retail_sales
WHERE transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	category IS Null
	OR
	Quantiy IS NULL
	OR
	Price_per_unit IS NULL
	OR
	Cogs IS NULL
	OR
	total_sale IS NULL;

SELECT count(*) FROM retail_sales;

--Data Exploration

-- How many sales we have?

SELECT count(total_sale)FROM retail_sales;

-- How many unique cutomers we have

SELECT COUNT(DISTINCT customer_id)FROM retail_sales;

--total number of Category

SELECT COUNT(DISTINCT category) FROM retail_sales;
SELECT DISTINCT category FROM retail_sales;

--Data Analysis and Business Key Problems

--1. retrieve all columns for sales made on '2022-11-05'
SELECT * FROM retail_sales
Where sale_date = '11/05/2022';

--2. retrieve all transactions where the category is 'CLothing and 'quantity=10'in nov 2022
SELECT * FROM retail_sales
WHERE category='Clothing' AND quantiy>3 AND TO_CHAR(sale_date,'yyyy-mm')='2022-11'

--3. calculate total sales for each category
SELECT category, Sum(total_sale) FROM retail_sales
GROUP BY category;

--4. find the average age of customers who have purchased items from the'Beauty' category'
SELECT round(AVG(age),2) FROM retail_sales
WHERE category='Beauty';

--5.find all transactions where total sales is greater than 1000.
SELECT * FROM retail_sales
Where total_sale>1000;

--6.total number of transactions(transaction_id) made by each gender in each category.
SELECT gender,category, COUNT (transactions_id)as total_trans FROM retail_sales
Group By Gender, category; 

--7.calculate the average sale for each month. Find out the best selling month in each year
SELECT Extract(year FROM sale_date) as year, 
		Extract(month FROM sale_date) as month,
		round(avg(total_sale)) as avg_sale,
		Rank() Over(partition by extract(Year from sale_date)Order by Avg(total_sale) DESC)
FROM retail_sales
Group BY year, Month
ORDER By year, Avg_sale DESC

--8. find the top 5 customers based on the highest total sales
SELECT customer_id, SUM(total_sale) from retail_sales
Group by 1
ORDER BY 2 DESC
LIMIT 5;

--9. find the number of unique customers who purchased items from each category
SELECT COUNT(DISTINCT customer_id) as customers, category FROM retail_sales
Group by category;

--10.create each shift and number of orders(EX: morning<=12, afternoon between 12 and 17, Eevning>17)
with hourly_rate
AS
(
SELECT *,
	Case
		when EXTRACT(hour from sale_time)<12 then 'morning'
		when EXTRACT(hour from sale_time) between 12 and 17 then 'afternoon'
		else 'evening'
	end as shift
From retail_sales
)
SELECT shift, count(*)
from hourly_rate
group by shift; 