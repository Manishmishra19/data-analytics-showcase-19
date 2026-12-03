-- Step1 . Create a Database.
create database sales_data_db ;
use  sales_data_db ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- Check the total row count (it should match the row count in Excel)
SELECT COUNT(*) FROM SalesData;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- Check column names and data types (describe)
describe salesdata ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- See a sample of the first 10 rows
select * from salesdata limit 10 ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- Backticks (`Order Date`): If a column name contains spaces or special characters, you must enclose it in backticks in every query;
--  otherwise, MySQL will throw a syntax error.

-- ALTER TABLE ... RENAME COLUMN: This changes the column name to a permanent,
--  space-free format (e.g., `order_date`), allowing future queries to be written more cleanly and efficiently.

alter table salesdata rename column `ï»¿Order ID` TO order_id;

describe salesdata ;

USE sales_data_db;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

ALTER TABLE SalesData RENAME COLUMN `Order Date` TO order_date;
ALTER TABLE SalesData RENAME COLUMN `Year` TO year;
ALTER TABLE SalesData RENAME COLUMN `Quarter` TO quarter;
ALTER TABLE SalesData RENAME COLUMN `Month` TO month;
ALTER TABLE SalesData RENAME COLUMN `Month Number` TO month_number;
ALTER TABLE SalesData RENAME COLUMN `Day` TO day;


USE sales_data_db;


SELECT VERSION();

describe salesdata ;


SELECT DATABASE();
SHOW CREATE TABLE SalesData;
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

describe salesdata ;


USE sales_data_db;

ALTER TABLE SalesData RENAME COLUMN `Year Month` TO ym;
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

ALTER TABLE SalesData RENAME COLUMN `Weekday` TO weekday;
ALTER TABLE SalesData RENAME COLUMN `Weekend/Weekday` TO weekend_weekday;
ALTER TABLE SalesData RENAME COLUMN `Customer ID` TO customer_id;
ALTER TABLE SalesData RENAME COLUMN `Customer Segment` TO customer_segment;
ALTER TABLE SalesData RENAME COLUMN `Salesperson` TO salesperson;
ALTER TABLE SalesData RENAME COLUMN `Sales Channel` TO sales_channel;
ALTER TABLE SalesData RENAME COLUMN `Region` TO region;
ALTER TABLE SalesData RENAME COLUMN `State` TO state;
ALTER TABLE SalesData RENAME COLUMN `City` TO city;
ALTER TABLE SalesData RENAME COLUMN `Product Category` TO product_category;
ALTER TABLE SalesData RENAME COLUMN `Subcategory` TO subcategory;
ALTER TABLE SalesData RENAME COLUMN `Product` TO product;
ALTER TABLE SalesData RENAME COLUMN `Quantity` TO quantity;
ALTER TABLE SalesData RENAME COLUMN `Unit Price` TO unit_price;
ALTER TABLE SalesData RENAME COLUMN `Discount %` TO discount_pct;
ALTER TABLE SalesData RENAME COLUMN `Discount Amount` TO discount_amount;
ALTER TABLE SalesData RENAME COLUMN `Sales` TO sales;
ALTER TABLE SalesData RENAME COLUMN `Cost` TO cost;
ALTER TABLE SalesData RENAME COLUMN `Profit` TO profit;
ALTER TABLE SalesData RENAME COLUMN `Profit Margin %` TO profit_margin_pct;
ALTER TABLE SalesData RENAME COLUMN `Order Status` TO order_status;
ALTER TABLE SalesData RENAME COLUMN `Payment Method` TO payment_method;
ALTER TABLE SalesData RENAME COLUMN `Shipping Mode` TO shipping_mode;
ALTER TABLE SalesData RENAME COLUMN `Shipping Days` TO shipping_days;
ALTER TABLE SalesData RENAME COLUMN `Campaign` TO campaign;
ALTER TABLE SalesData RENAME COLUMN `Customer Rating` TO customer_rating;
ALTER TABLE SalesData RENAME COLUMN `Target Sales` TO target_sales;
ALTER TABLE SalesData RENAME COLUMN `Profit margin` TO profit_margin;
ALTER TABLE SalesData RENAME COLUMN `Total Sales` TO total_sales;
ALTER TABLE SalesData RENAME COLUMN `Total Profit` TO total_profit;
ALTER TABLE SalesData RENAME COLUMN `Total Orders` TO total_orders;
ALTER TABLE SalesData RENAME COLUMN `Unique Customers` TO unique_customers;
ALTER TABLE SalesData RENAME COLUMN `Average Sales` TO average_sales;
ALTER TABLE SalesData RENAME COLUMN `Highest Sales` TO highest_sales;
ALTER TABLE SalesData RENAME COLUMN `Lowest Sales` TO lowest_sales;
ALTER TABLE SalesData RENAME COLUMN `Delivered Orders` TO delivered_orders;
ALTER TABLE SalesData RENAME COLUMN `Returned Orders` TO returned_orders;
ALTER TABLE SalesData RENAME COLUMN `Total Quantity` TO total_quantity;
ALTER TABLE SalesData RENAME COLUMN `Return Rate` TO return_rate;
ALTER TABLE SalesData RENAME COLUMN `Region-wise Sales` TO region_wise_sales;
ALTER TABLE SalesData RENAME COLUMN `Category-wise Profit` TO category_wise_profit;

describe salesdata ;
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- These three lines are for converting the text-based date into a proper date format for MySQL:

-- It temporarily disables MySQL's safe-update lock, allowing updates to be executed without requiring a primary key or a key column condition.
set sql_safe_updates = 0;


-- Updates the values ​​by converting text-based dates (e.g., '15-01-2024') into the standard format (YYYY-MM-DD) used by the system.
update salesdata set order_date =str_to_date(order_date, '%d-%m-%Y');

-- It permanently changes the column's data type from text to date, ensuring that date filters, sorting, and month/year queries work correctly.
alter table salesdata modify order_date date ;

describe salesdata ;



select * from salesdata limit 15 ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    
-- Based on your sample rows and table columns, here is a complete cleaning script to address all areas requiring attention—such as currency/
-- comma-formatted values ​​(sales, cost, profit, total_sales, total_profit), dates (order_date), and extra spaces or blank values ​​(in text columns).


-- Step 1: Clean Currency & Numeric Text Columns (sales, cost, profit, total_sales, total_profit)
-- These columns contain 'â‚¹' (UTF-8 encoded ₹), '₹', spaces, and commas (,); additionally, empty values ​​must be converted to NULL:

-- This UPDATE expression cleans your five numeric columns (sales, cost, profit, total_sales, total_profit) and prepares them for conversion to the DOUBLE data type.
-- Within each column, the functions operate from the inside out. Let’s look at the `sales` column as an example to see how this works, step-by-step:
-- 1. `TRIM(sales)`
-- First, it removes any extra spaces from the beginning and end of the value (e.g., "  ₹ 11,309.80  " → "₹ 11,309.80").
-- 2. Three `REPLACE(...)` Functions (Inside-Out)
-- The innermost `REPLACE(..., ',', '')`: Removes all commas (,) from within the number (e.g., "1,99,61,357.66" → "19961357.66").
-- The middle `REPLACE(..., '₹', '')`: Removes the standard rupee symbol (₹).
-- The outermost `REPLACE(..., 'â‚¹', '')`: Removes the garbled symbol (â‚¹) that appears due to UTF-8 encoding issues.
-- 3. `NULLIF(..., '')`
-- If, after cleaning, the value remains completely empty (an empty string, ''), `NULLIF` converts it into a proper SQL `NULL`. 
-- This prevents errors that would otherwise occur when attempting to convert an empty string into a `DOUBLE` data type.




use sales_data_db ;


update salesdata
set
	sales = NULLIF(REPLACE(REPLACE(REPLACE(TRIM(sales), 'â‚¹', ''), '₹', ''), ',', ''), ''),
    cost = NULLIF(REPLACE(REPLACE(REPLACE(TRIM(cost), 'â‚¹', ''), '₹', ''), ',', ''), ''),
    profit = NULLIF(REPLACE(REPLACE(REPLACE(TRIM(profit), 'â‚¹', ''), '₹', ''), ',', ''), ''),
    total_sales = NULLIF(REPLACE(REPLACE(REPLACE(TRIM(total_sales), 'â‚¹', ''), '₹', ''), ',', ''), ''),
    total_profit = NULLIF(REPLACE(REPLACE(REPLACE(TRIM(total_profit), 'â‚¹', ''), '₹', ''), ',', ''), '');
    
    
-- Step 2: Clean Extra Spaces and Empty Strings in Text Columns
-- Remove extra spaces from the beginning and end of text columns, and convert blank/empty strings ('') to NULL:

UPDATE SalesData
SET 
    quarter = NULLIF(TRIM(quarter), ''),
    month = NULLIF(TRIM(month), ''),
    weekday = NULLIF(TRIM(weekday), ''),
    weekend_weekday = NULLIF(TRIM(weekend_weekday), ''),
    customer_id = NULLIF(TRIM(customer_id), ''),
    customer_segment = NULLIF(TRIM(customer_segment), ''),
    salesperson = NULLIF(TRIM(salesperson), ''),
    sales_channel = NULLIF(TRIM(sales_channel), ''),
    region = NULLIF(TRIM(region), ''),
    state = NULLIF(TRIM(state), ''),
    city = NULLIF(TRIM(city), ''),
    product_category = NULLIF(TRIM(product_category), ''),
    subcategory = NULLIF(TRIM(subcategory), ''),
    product = NULLIF(TRIM(product), ''),
    order_status = NULLIF(TRIM(order_status), ''),
    payment_method = NULLIF(TRIM(payment_method), ''),
    shipping_mode = NULLIF(TRIM(shipping_mode), ''),
    campaign = NULLIF(TRIM(campaign), '');    

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- Step 3  Change Data Types of Numeric Columns to DOUBLE
-- Now cleaned currency/amount columns data type is DOUBLE from text:


-- --1. To View the Exact Value & Hidden Characters in Row 3
-- OFFSET 2 + LIMIT 1: Retrieves only the 3rd row (since counting begins at 0).
-- HEX(profit): Displays each byte of the value in hexadecimal format—this helps in identifying invisible spaces, encoding glitches (e.g., â‚¹), or hidden symbols.



describe salesdata ;

USE sales_data_db;

SELECT profit, HEX(profit)
FROM SalesData
LIMIT 1 OFFSET 2;
    

-- 2. For Identifying Non-Numeric / Invalid Profit Rows
-- profit IS NOT NULL: Skips blank/NULL rows.
-- NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$' (depending on your MySQL version, you could 
-- also try ^[+-]?[0-9]+(\\.[0-9]+)?$ or ^-?[0-9]+(\.[0-9]+)?$): Lists rows that do not appear as valid decimal 
-- numbers (e.g., -417.37 or 2331.66)—allowing you to fix them via an UPDATE statement and resolve 'DOUBLE' conversion errors.
    
SELECT profit
FROM SalesData
WHERE profit IS NOT NULL
  AND profit NOT REGEXP '^-?[0-9]+(\\.[0-9]+)?$';    
  
  

ALTER TABLE SalesData
    MODIFY COLUMN sales DOUBLE,
    MODIFY COLUMN cost DOUBLE,
    MODIFY COLUMN profit DOUBLE,
    MODIFY COLUMN total_sales DOUBLE,
    MODIFY COLUMN total_profit DOUBLE;



-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////



-- A. Basic business analysis
-- 1. Total Sales, Profit and Orders
select * from salesdata limit 5 ;

select
sum(sales)as total_sales ,
sum(profit) as total_profit ,
count(distinct order_id) as total_orders 
from salesdata ;


-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- 2. Region-wise Sales Performance

select * from salesdata limit 10 ;


select 
	region,
	sum(sales) as total_sales ,
	sum(profit) as total_profit ,
	count(distinct order_id) as total_orders
from salesdata
group by region
order by total_sales desc ;


-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////    

-- 3. Top 5 Products by Revenue
use sales_data_db ;
select * from salesdata limit 10 ;

SELECT
    Product,
    SUM(sales) AS Revenue,
    SUM(profit) AS Profit
FROM SalesData
GROUP BY Product
ORDER BY Revenue DESC
LIMIT 5;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- 4. Monthly Sales Trend

select * from salesdata limit 10 ;

select
	year(order_date) as sales_year,
	month(order_date) as month_number ,
	monthname(order_date) as month_name,
	sum(sales) as monthly_sales
from salesdata
group by 
	year(order_date),
	month(order_date),
	monthname(order_date)
order by sales_year,month_number ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


-- 5. Order Status Analysis

select * from salesdata limit 10 ;

select 
	order_status ,
	count(distinct order_id) as total_orders ,
	sum(sales) as total_sales
	from salesdata
group by order_status ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- B. Intermediate SQL – Interview-oriented questions
-- 6. Find loss-making products

select * from salesdata limit 10 ;

SELECT
    Product,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM SalesData
GROUP BY Product
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


-- 7. Salesperson performance ranking

select * from salesdata limit 10 ;

select
	salesperson,
	sum(sales) as total_sales,
	sum(profit)as total_profit ,
	dense_rank() over ( 
		order by sum(sales) desc
	) as sales_rank
from salesdata
group by salesperson ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- 8. Region-wise return rate

select * from salesdata limit 10 ;

select
	region,
	count(distinct order_id ) as total_orders ,
	count(distinct Case 
			when order_status = 'Returned'
			then order_id end) 
	as returned_orders,
	round(
				100.0 * count(distinct Case 
			when order_status = 'Returned'
			then order_id end) /
			Nullif(count(distinct order_id),0),
			2
			) as return_rate_percentage
from salesdata
group by region
order by return_rate_percentage desc ;        

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- 9. Category-wise profit margin

select * from salesdata limit 10 ;

SELECT
    product_category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS Profit_Margin_Percent
FROM SalesData
GROUP BY product_category
ORDER BY Profit_Margin_Percent DESC;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- 10. High discount but low profitability.
-- Business Question: Is offering high discounts reducing product profitability?

select * from salesdata limit 15 ;

select
	product,
	round(avg(discount_pct),2) as avg_discount ,
	round(sum(sales),2) as total_sales ,
	round(sum(profit),2) as total_profit ,
	round(
			SUM(profit) / NULLIF(SUM(sales), 0) * 100,
            2) 
	as profit_margin
from salesdata 
group by product
order by avg_discount desc ;

-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- Query 11 – Customer Lifetime Revenue Ranking

use  sales_data_db ;

select * from salesdata limit 15 ;
describe salesdata ;

select
	customer_id ,
	round(sum(sales),2) as lifetime_revenue,
	count(distinct order_id) as total_orders ,
	dense_rank() over ( 
			order by sum(sales) desc
		) as customer_rank 
from salesdata
group by customer_id
order by lifetime_revenue desc ;


-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
-- ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

-- Query 12 – Year-over-Year (YoY) Sales Comparison

use  sales_data_db ;
describe salesdata ;
select * from salesdata limit 15 ;

with yearly_sales as (
	select 
		year(order_date) as sales_year ,
        sum(sales) as total_sales
        from salesdata
        where order_date is not null
        group by year(order_date)
),   
   
sales_comparison as (
	select 
		sales_year,
        total_sales,
        LAG(total_sales) over (
			order by sales_year) as previous_year_sales
        from yearly_sales
)

select 
	  sales_year,
      round(total_sales ,2) as current_year_sales,
      round(previous_year_sales ,2 ) as previous_year_sales ,
      round(total_sales - previous_year_sales ,2 ) as sales_growth , 
      round((total_sales - previous_year_sales)/nullif(previous_year_sales ,0) * 100, 2) as yoy_growth_percentage
from sales_comparison
order by sales_year ;      


