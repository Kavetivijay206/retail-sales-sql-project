create database GPT_data;
use GPT_data;

select * from customers;
select * from order_items;
select * from orders;
select * from products;



####---Monthly revenue & profit trend---#####

select month(orders.order_date)`Month`, round(sum(order_items.sales))Revenue, round(sum(order_items.profit))Profit
from orders join order_items on orders.order_id=order_items.order_id group by 1 order by 1;

#####-----Year-over-year (YoY) growth----####

select `year`, Current_year, Previous_Year, Current_year-Previous_Year as `Difference` from
(select `year`, Current_year, lag(Current_Year) over(order by `year`)Previous_Year
from
(select year(orders.order_date)`year`, floor(sum(order_items.sales))Current_Year
from orders join order_items on orders.order_id=order_items.order_id group by 1)HJK)LKJ;

#########-----Top 10 products by sales & profit----#######

select Products.`name`, Floor(sum(order_items.sales))totalsales, Floor(sum(order_items.profit))Profit 
from products join order_items on products.product_id=order_items.product_id
 group by 1 order by 2 desc limit 10;
 
 #####-----Region-wise contribution to revenue-----#######
 
 select orders.region, sum(order_items.sales)TotalSales
 from orders join order_items on orders.order_id=order_items.order_id group by 1;
 
 ######------Top 10 high-value customers (by lifetime spend)-----########
 
 select Customers.`name`, floor(sum(order_items.sales))Spent from
 customers join orders on customers.Customer_id=orders.Customer_id
 join order_items on order_items.order_id=orders.order_id group by 1 order by 2 desc limit 10;
 
 #####----Average order value (AOV) per customer---####
 
 select customers.`name`, round(sum(order_items.sales)/count(distinct order_items.order_id)) as Avg_Order_Value
 from Customers join orders on Customers.Customer_id=orders.Customer_id
 join order_items on orders.order_id=order_items.order_id group by 1;
 

####------Best & worst performing categories (profit margin)---###### 


 select products.category,
 round(sum(order_items.sales)) as total_sales,
 round(sum(order_items.profit)) as total_Profit,
  concat(round(sum(order_items.profit)/ (sum(order_items.sales)) * 100),"%") as profit_Margin
  from products join order_items on products.product_id=order_items.product_id
  group by 1 order by 4 desc;
  
  ##########----Top sub-categories by YoY growth------###
  
  select year(orders.order_date)`year`,products.sub_category, round(sum(order_items.sales))CurrentYear,
  lag(sum(order_items.sales)) over(partition by products.sub_category order by year(orders.order_date))PreviousYear
  from orders join order_items on orders.order_id=order_items.order_id
  join products on products.product_id=order_items.product_id group by 1,2;
  
 

