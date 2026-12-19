 CREATE DATABASE PRO_SALES;
 use pro_sales;
 SELECT * FROM sales;

set sql_safe_updates=0;

UPDATE sales
SET purchase_date =
CASE
    WHEN purchase_date REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{2}$'
        THEN STR_TO_DATE(purchase_date, '%d-%m-%y')

    WHEN purchase_date REGEXP '^[0-9]{2}-[A-Za-z]{3}-[0-9]{4}$'
        THEN STR_TO_DATE(purchase_date, '%d-%b-%Y')
END;

alter table sales modify purchase_date date;

update sales set time_of_purchase = str_to_date( time_of_purchase, '%H:%i:%s');
ALTER TABLE SALES MODIFY time_of_purchase TIME;

ALTER TABLE SALES MODIFY product_name VARCHAR(50);

ALTER TABLE SALES MODIFY gender VARCHAR(10);
ALTER TABLE SALES MODIFY ï»¿transaction_id VARCHAR(50);
ALTER TABLE SALES MODIFY customer_id VARCHAR(50);
ALTER TABLE SALES MODIFY customer_name VARCHAR(50);
ALTER TABLE SALES MODIFY product_id VARCHAR(50);
ALTER TABLE SALES MODIFY payment_mode VARCHAR(20);
ALTER TABLE SALES MODIFY status VARCHAR(50);

SELECT * FROM SALES;



-- Q1. What are the top 5 most selling products by quantity?

select product_name,
       sum(quantiy) as total_quantiy_sold
from sales where status='delivered'
group by product_name
order by total_quantiy_sold desc
limit 5;

-- Q2. Which products are most frequently cancelled?

select product_name,
count(*) as total_number_of_cancelled
from sales
where status='cancelled'
group by product_name
order by total_number_of_cancelled desc;

-- Q3. What times of the day has the highest number of purchases?

select 
case
     when hour(time_of_purchase) between 6 and 18 then 'Day Time'
     else 'night Time'
     end as time_of_day,
     count(*) as total_orders
from sales
group by time_of_day
order by total_orders desc;

select * from sales;

-- Q4. Who are the top 5 highest spending customers?

SELECT 
customer_id,
customer_name, 
sum(quantiy*price) as total_amount_spend
from sales
where status='delivered'
group by customer_id, customer_name
order by total_amount_spend desc
limit 5;

-- Q5. Which product categories generate the highest revenue?

 select product_category,
        sum(quantiy*price) as total_revenue
        from sales
        where status='delivered'
        group by product_category
        order by total_revenue desc;
 
-- Q6. What is the return/cancellation rate per product category?

select product_category,
count(*) as total_products,
sum(status='returned') as returned_orders,
sum(status='cancelled') as cancelled_orders,
sum(status='returned')/count(*) as returned_order_rate,
sum(status='cancelled')/count(*) as cancelled_order_rate
from sales
group by product_category;


-- Q7. What is the most preferred payment mode?

select payment_mode,
count(*) as total_orders
from sales
group by payment_mode
order by total_orders desc;

-- Q8. How does age group affect purchasing behaviour?

SELECT 
case when customer_age between 1 and 15 then 'Kids'
     when customer_age between 16 and 22 then 'teenages' 
     when customer_age between 23 and 30 then 'adults'
     else 'seniors'
     end as age_groups,
     sum(quantiy*price) as purchsing_count
     from sales
     group by age_groups
     order by purchsing_count desc;
     

-- Q9. What is the monthly sales trend?

select 
date_format(purchase_date, '%Y-%M') AS sale_of_month,
sum(quantiy*price) as total_sale,
sum(quantiy) as total_quantiy_sold
from sales
group by sale_of_month
order by  total_sale desc;
-- Q10. Are certain genders buying more specifi product categories?

select gender,
product_category,
count(product_category) as no_of_products
from sales
group by gender,product_category
order by  no_of_products desc;