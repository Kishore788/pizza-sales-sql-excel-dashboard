create database pizza_db;
select*from pizza_sales;
select sum(total_price) as total_revenue from pizza_sales;
select sum(total_price)/count(distinct(order_id)) as avg_order_value from pizza_sales ;
select sum(quantity) as tot_pizza_sold from pizza_sales;
select count(distinct(order_id)) as tot_orders from pizza_sales;
select cast(cast(sum(quantity) as decimal(10,2)) / cast(count(distinct(order_id)) as decimal(10,2)) as decimal(10,2)) as avg_pizza_per_order from pizza_sales;

SELECT * FROM pizza_sales LIMIT 5;

SELECT 
    DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY order_day
ORDER BY Total_orders DESC;

SELECT DISTINCT order_date FROM pizza_sales WHERE order_date LIKE '13-%' OR order_date LIKE '14-%' LIMIT 5;

SELECT 
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS Total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY order_hour;

select pizza_category,sum(total_price) as tot_sale_by_category,
round(sum(total_price)*100/(select  sum(total_price) from pizza_sales),2) as percentage_pizza_category
from pizza_sales
group by pizza_category;

select pizza_size,sum(total_price) as tot_sale_by_category,
round(sum(total_price)*100/(select  sum(total_price) from pizza_sales),2) as percentage_pizza_category
from pizza_sales
group by pizza_size;

select pizza_category,cast(sum(total_price) as decimal(10,2)) as Total_Pizzas_Sold
from pizza_sales
GROUP BY pizza_category
ORDER BY Total_Pizzas_Sold DESC;


SELECT 
    pizza_category, 
    SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;


SELECT 
    pizza_name, 
    SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold DESC
LIMIT 5;

SELECT 
    pizza_name, 
    SUM(quantity) AS Total_Pizzas_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold ASC
LIMIT 5;