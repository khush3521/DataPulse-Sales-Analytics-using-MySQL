create database sql_prac;


use sql_prac;


-- Show all records from sales table.
select * from sales_practice_dataset_sql;

-- Show only Order_ID, Customer_Name, and City.
select order_id , customer_name , city  from sales_practice_dataset_sql;

-- Count total number of orders.
Select count(order_id) as Total_order from  sales_practice_dataset_sql;

-- Show distinct cities.
select distinct(city) as Total_city_name from sales_practice_dataset_sql;

-- Show distinct payment modes
select distinct(payment_mode) as Total_payment_mode from sales_practice_dataset_sql;
-- Show distinct payment modes and how many value in payment modes
select count(payment_mode) as number_of_transaction , payment_mode as Total_payment_mode from sales_practice_dataset_sql 
group by payment_mode ;

--  Show orders from 'Mumbai'.
select *  from sales_practice_dataset_sql where city="mumbai";

-- Show orders where Quantity ≥ 4.
select * from sales_practice_dataset_sql where Quantity >= 4;

-- Show orders where Price > 20000.
select * from sales_practice_dataset_sql where Price > 20000;

-- Sort orders by Order_Date ascending.
select * from sales_practice_dataset_sql order by order_date asc;

-- Sort by Price descending.
select * from sales_practice_dataset_sql order by price desc;

-- Show top 10 highest priced orders.
select * from sales_practice_dataset_sql order by price desc limit 10 ;

-- Find minimum price.
select price as minimum_price from sales_practice_dataset_sql order by price asc limit 1;
select min(price) as minimum_price from sales_practice_dataset_sql;

-- Find maximum price.
select price as maximum_price from sales_practice_dataset_sql order by price desc limit 1;
select max(price) Maximum_price from  sales_practice_dataset_sql;

-- Find average price.
select avg(price) Maximum_price from  sales_practice_dataset_sql;

-- Show orders between '2025-01-01' and '2025-01-31'.
select * from sales_practice_dataset_sql where order_date between '2025-01-01' and  '2025-01-31' ;

-- Calculate total revenue of all orders.
select sum(quantity*price) as total_revenue  from sales_practice_dataset_sql ;

--  Calculate total revenue per city.
select city , sum(quantity*price) Total_revnue from sales_practice_dataset_sql group by city ;

-- Calculate total revenue per category.
select category , sum(quantity*price) Total_revenue from sales_practice_dataset_sql group by category;

-- Count total orders per city.
select city, count(order_id) as Total_order from sales_practice_dataset_sql group by city;

-- Count total orders per payment mode.
select payment_mode , count(order_id) from sales_practice_dataset_sql group by payment_mode;

-- Find total quantity sold per product.
select product , sum(quantity) as Total_quantity from sales_practice_dataset_sql group by product;

-- Find top 5 customers by total spending.
select customer_id , customer_name ,  sum(quantity*price) as Total_spending   from 
sales_practice_dataset_sql group by Customer_ID , customer_name order by total_spending desc limit 5;

-- Find city with highest revenue.
Select distinct(city) , sum(quantity*price)  as Total_revenue  from sales_practice_dataset_sql
group by city order by total_revenue desc limit 1;

-- Find product with lowest total quantity sold.
select product , sum(quantity) as Total_quantity from sales_practice_dataset_sql 
group by product order by total_quantity asc limit 1;

-- Find average order value per city.
select  city ,avg(quantity*price) as avg_value_order from sales_practice_dataset_sql
group by  city order by   avg_value_order desc;

-- Show monthly revenue (group by month).
select monthname(order_date) as month_number, sum(quantity*price) as Monthly_revenue from sales_practice_dataset_sql
group by month_number order by month_number desc ;                    

-- Show monthly total quantity sold.
select monthname(order_date) as month_name , sum(quantity) as quantity_sold from sales_practice_dataset_sql 
group by month_name order by month_name desc;

-- Find customers who placed more than 5 orders.
select count(order_id ) as Total_orders, customer_id , customer_Name  from sales_practice_dataset_sql 
group by customer_id , customer_name   Having count(order_id) >=3 ;


-- Find products with total revenue > 100000.
select product , sum(quantity * price ) as revenue from sales_practice_dataset_sql 
 group by product having  revenue > 100000 ;
 
-- Find customers who purchased 'Laptop'.
SELECT DISTINCT Customer_Name
FROM sales_practice_dataset_sql
WHERE Product = 'Laptop';
 SELECT * FROM sql_prac.sales_practice_dataset_sql;
 
-- Find customers who used both 'UPI' and 'Cash'.
SELECT customer_name FROM sales_practice_dataset_sql
WHERE payment_mode IN ('UPI','Cash')
GROUP BY customer_name HAVING COUNT(DISTINCT payment_mode) = 2; 

-- Find second highest price.
SELECT distinct PRICE FROM sales_practice_dataset_sql 
order by PRICE DESC LIMIT 1 OFFSET 1 ;

-- 	Find orders above average price.
select order_id , price from sales_practice_dataset_sql
where price >( select avg(price) from sales_practice_dataset_sql);

-- 	Find top 3 cities by revenue.
select sum(quantity * price) as revenue ,  city from sales_practice_dataset_sql
group by city order by revenue desc limit 3;

-- 	Find customers who never used Cash.
select customer_id , payment_mode from sales_practice_dataset_sql
where payment_mode not in ("cash");

SELECT customer_id  FROM sales_practice_dataset_sql
GROUP BY customer_id
HAVING SUM(payment_mode = 'Cash') = 0;

