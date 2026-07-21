#                                              Sales Anaylsis
create database sales;
use sales;
select sum(sales) from `big sales`;
select sum(profit) from `big sales`;
select count(order_id) from `big sales`;
select count(customer_name) from `big sales` ;
select country,sum(sales) from `big sales`
group by country;
select state,sum(sales) from `big sales`
group by state;
select Region ,sum(sales) from `big sales`
group by region;
select category,sum(sales) from `big sales`
group by category;
select sub_category,sum(sales) from `big sales`
group by sub_category;
select segment,sum(sales) from `big sales`
group by segment;
select ship_mode, count(order_id) from `big sales`
group by ship_mode ;
select customer_name,sum(sales) from `big sales`
group by customer_name
order by sum(sales) desc
limit 10;
select product_name,sum(sales) from`big sales`
group by product_name
order by sum(sales) desc
 limit 10;
 select product_name,sum(profit) from `big sales`
 group by product_name
 order by sum(profit) desc
 limit 10;
 select date_format(order_date,'%y-%m') AS month,
 sum(sales) AS total_sales
 from `big sales`
 group by date_format(order_date,'%y-%m')
 order by month desc;
 select product_name,year,sum(sales) 
 from `big sales`
 group by product_name,year
 order by sum(sales) desc
 limit 10;
 select product_name,sum(profit) As total_loss
 from`big sales`
 group by Product_name
 having sum(profit)<0
 order by  (total_loss)asc
 limit 10;
 select customer_name ,count(order_id)
 from `big sales`
 group by customer_name
 having count(order_id)>1;
select* from `big sales`
;
select order_date,
quantity,
sum(quantity) over (order by order_date ) as running_total_product
from `big sales`;
select product_name,max(sales) 
from `big sales`
group by product_name
having max(sales)
order by product_name asc
;
select customer_name,
product_id,
sum(sales)
from `big sales`
where customer_name ="Toby Braunhardt"
group by product_id,customer_name;
select country,product_name,
sum(sales)
from `big sales`
where country="sweden"
group by country,product_name;
select customer_name,sales,
 row_number() over(partition by customer_name order by sales desc) as rows_no
 from`big sales`
 group by customer_name,sales
 order by sales desc
;
select product_name,profit,
case 
when profit <30  then 'low risk'
when profit between 80 and 100 then 'medium risk'
else 'high risk' end category
from `big sales`
order by product_name asc
limit 10;
show tables;
select*from`big sales`
