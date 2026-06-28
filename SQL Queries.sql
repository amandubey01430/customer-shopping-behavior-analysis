select * from customers.customer_details;

select gender, sum(purchase_amount)
from customers.customer_details
group by gender;

select customer_id, purchase_amount
from customers.customer_details
where purchase_amount > (select avg(purchase_amount) from customers.customer_details);

select item_purchased, round(avg(review_rating),2) as average_product_rating
from customers.customer_details
group by item_purchased
order by average_product_rating desc
limit 5;

select shipping_type, round(avg(purchase_amount),2) as average_purchase_amount
from customers.customer_details
where shipping_type in ("Express", "Standard")
group by shipping_type;

select subscription_status, count(customer_id) as total_customers,
round(avg(purchase_amount),2) as average_amount, sum(purchase_amount) as total_revenue
from customers.customer_details
group by subscription_status;

select item_purchased,
round(sum(case when discount_applied = "Yes" then 1 else 0 end) / count(*) * 100,2) as discount_rate
from customers.customer_details
group by item_purchased
order by discount_rate desc
limit 5;

select
(case 
	when previous_purchases = 1 then "New"
	when previous_purchases between 2 and 8 then "Returning"
	when previous_purchases > 8 then "Loyal"
end) as customer_segment,
count(customer_id) as number_of_customers
from customers.customer_details
group by customer_segment;

with product_rank as (
select category, item_purchased,
count(customer_id) as total_orders,
row_number() over(partition by category order by count(customer_id) desc) as ranks
from customers.customer_details
group by category, item_purchased)
select category, item_purchased,
total_orders, ranks
from product_rank
where ranks <=3
order by category, ranks;

select subscription_status,
count(customer_id) as repeat_customers
from customers.customer_details
where previous_purchases > 5
group by subscription_status;


select age_group, 
sum(purchase_amount)
from customers.customer_details
group by age_group;

















