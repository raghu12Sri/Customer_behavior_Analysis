select * from customer_behaviour;

--1. Revenue Analysis
-- compared total revenue by male and female customer.

select Gender, sum(purchase_amount) as Revenue
from Customer_behaviour
group by gender;

--2. Discount & Spending Analysis 
-- Identified discount users whose purchase amounts were at or above the overall average.

select customer_id, purchase_amount
from customer_behaviour 
where discount_applied = 'Yes' and
purchase_amount >= (select Avg(purchase_amount) from customer_behaviour);

-- 3. Product Rating Analysis
-- Ranked the top 5 products by average review rating.
select item_purchased as Product,
round(avg(review_rating::numeric),2) Rating,
Rank()over(order by avg(review_rating )desc) as Rank
from customer_behaviour
group by item_purchased
Limit 5;

-- 4. Shipping Analysis 
--Compared average purchase amounts for Standard and Express shipping.
select shipping_type,
round(avg(purchase_amount),2) as Average
from customer_behaviour
where Shipping_type in ('Standard', 'Express')
group by shipping_type

-- 5. Subscription Analysis 
--Compared customer counts, average spending, and total revenue between subscribers and non-subscribers.
select subscription_status,
	count(customer_id) as Customer_count,
	round(avg(purchase_amount),2) as Average_spending,
	sum(purchase_amount) as Total_revenue
from customer_behaviour
group by subscription_status;

-- 6. Discount Dependency Analysis 
--Identified the top 5 products by percentage of purchases with discounts applied.
select item_purchased,
	round(100* sum(case when discount_applied = 'Yes' then 1 else 0 end)/count(*),2) as Discount_rate
from customer_behaviour
group by item_purchased
order by Discount_rate desc
limit 5 

-- 7. Customer Segmentation 
--Classified customers into New, Returning, and Loyal segments based on previous purchases.
with customer_type as (
select customer_id, previous_purchases,
case 
	when previous_purchases <= 2 then 'New'
	when previous_purchases between 3 and 15 then 'Returning'
	else 'Loyal'
	end as Customer_Segment
from customer_behaviour
)
select customer_Segment, count(*) As "Number of Customer"
from customer_type
group by customer_Segment

-- 8. Product Popularity Analysis
--Identified the top 3 most purchased products within each category.
WITH item_counts AS (
    SELECT category,
           item_purchased,
           COUNT(customer_id) AS total_orders,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY COUNT(customer_id) DESC) AS item_rank
    FROM customer_behaviour
    GROUP BY category, item_purchased
)
SELECT item_rank,category, item_purchased, total_orders
FROM item_counts
WHERE item_rank <=3;


-- 9. Repeat Buyer Analysis 
--Compared subscription status among customers with more than 5 previous purchases.
select subscription_status,
count(customer_id) as repeated_buyer
from customer_behaviour
where previous_purchases >5
group by subscription_status;

-- 10. Age Group Revenue Analysis
-- Compared total revenue across customer age groups.
select age_group,
sum(purchase_amount) as Total_revenue
from customer_behaviour
group by age_group
order by Total_revenue desc;




