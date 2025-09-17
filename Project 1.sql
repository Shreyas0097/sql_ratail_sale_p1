-- Databricks notebook source
create database if not exists sales_analysis;

-- COMMAND ----------

use sales_analysis;

-- COMMAND ----------

Select * 
from workspace.sales_analysis.retail_sales_analysis
limit 5;

-- COMMAND ----------

select count(*)
from sales_analysis.retail_sales_analysis;

-- COMMAND ----------

-- Data cleaning
select * 
from sales_analysis.retail_sales_analysis
where 
  transactions_id is null
  or sale_date is null
  or sale_time is null
  or customer_id is null
  or gender is null
  or age is null
  or category is null
  or quantiy is null
  or price_per_unit is null
  or cogs is null
  or total_sale is null;

-- COMMAND ----------

delete from retail_sales_analysis
where 
  transactions_id is null
  or sale_date is null
  or sale_time is null
  or customer_id is null
  or gender is null
  or age is null
  or category is null
  or quantiy is null
  or price_per_unit is null
  or cogs is null
  or total_sale is null;

-- COMMAND ----------

-- Data Exploration 
-- How many sales we have 
select count(sale_date) as total_sales 
from sales_analysis.retail_sales_analysis;

-- COMMAND ----------

 -- How many unique customers we have 
 select count(distinct customer_id)
 from sales_analysis.retail_sales_analysis;

-- COMMAND ----------

-- for each custmor how many items he buyed and also how much quantity
select customer_id,category,sum(quantiy) as total_quantity
from sales_analysis.retail_sales_analysis
group by customer_id,category
order by customer_id,category;

-- COMMAND ----------

-- Data analysis or Business Key Problems & Answers
---------------------------------------------------------My Analysis & Findings----------------------------------------------------------------
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- COMMAND ----------

--Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * 
from workspace.sales_analysis.retail_sales_analysis
where sale_date =  '2022-11-05';

-- COMMAND ----------

-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select *
from sales_analysis.retail_sales_analysis
where category = 'Clothing' 
and sale_date between '2022-11-01' and '2022-11-30'
and quantiy >= 4;


-- COMMAND ----------

describe sales_analysis.retail_sales_analysis;

-- COMMAND ----------

-- Write a SQL query to calculate the total sales (total_sale) for each category.
select category,sum(total_sale) as total_sales
from sales_analysis.retail_sales_analysis
group by category
order by category;

-- COMMAND ----------

-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category
select avg(age)
from sales_analysis.retail_sales_analysis
where category = 'Beauty';

-- COMMAND ----------

-- Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * 
from sales_analysis.retail_sales_analysis 
where total_sale >1000;

-- COMMAND ----------

-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
select category, gender,count(*) as total_trans
from sales_analysis.retail_sales_analysis
group by category,gender
order by category;

-- COMMAND ----------

-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select 
  extract(year from sale_date) as year,
  extract(month from sale_date) as month,
  avg(total_sale) as avg_sale
from sales_analysis.retail_sales_analysis
group by 1,2
order by 1,3 DESC;

-- COMMAND ----------

-- Write a SQL query to find the top 5 customers based on the highest total sales 
select customer_id,sum(total_sale)
from sales_analysis.retail_sales_analysis
group by customer_id
order by sum(total_sale) desc
limit 5 ;

-- COMMAND ----------

--Write a SQL query to find the number of unique customers who purchased items from each category.
select category,count(distinct customer_id)
from sales_analysis.retail_sales_analysis
group by category;

-- COMMAND ----------

--Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
with hourly_sale as (
  select *,
    case 
      when extract(hour from sale_time) < 12 then 'Morning'
      when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
      else 'Evening'
    end as shift 
  from sales_analysis.retail_sales_analysis
)
select 
  shift,
  count(*) as total_orders 
from hourly_sale 
group by shift

-- end 