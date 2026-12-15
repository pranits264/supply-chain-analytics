# Dataset overview
select 
count(*) as total_rows,
count(distinct `order id`) as total_orders,
count(distinct `order item id`) as total_order_item,
count(distinct `customer id`) as total_unique_customer,
count(distinct `product card id`) as total_products
from supply_chain;


# order status 
select 
`order status`,
count(distinct `order id`) as total_orders
from supply_chain
group by `Order Status`
order by total_orders;

#sales performance by market
select
market,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales
from supply_chain
group by market
order by total_sales desc;

#Product category performance
select
`category name`,
count(distinct `order id`) as total_orders,
sum(`order item quantity`) as total_qnt,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `category name`
order by total_profit desc;

#Sales performance by customer segment
select
`customer segment`,
count(distinct `order id`) as total_orders,
count(distinct `customer id`) as total_customer,
sum(`order item quantity`) as total_qnt,
round(sum(sales),2) as total_sales
from supply_chain
group by `customer segment`
order by total_sales desc;

#Sales performance by shipping mode
select 
`shipping mode`,
count(distinct `order id`) as total_orders,
sum(`order item quantity`) as total_qnt,
round(sum(sales),2) as total_sales
from supply_chain
group by `shipping mode`
order by total_sales desc;

#Sales performance by order region
select 
`order region`,
count(distinct `order id`) as total_orders,
sum(`order item quantity`) as total_qnt,
round(sum(sales),2) as total_sales
from supply_chain
group by `order region`
order by total_sales desc;

#Order Status by Shipping Mode
select
`shipping mode`,
`order status`,
count(distinct `order id`) as total_orders
from supply_chain
group by 
`shipping mode`,
`order status`
order by 
`shipping mode`,
total_orders desc;

#diff between columns
SELECT
    ROUND(SUM(`Benefit per order`), 2) AS Total_Benefit,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Order_Profit,
    ROUND(SUM(`Benefit per order` - `Order Profit Per Order`), 2) AS Difference
FROM supply_chain;

#Sales and Profit by Shipping Mode
select
`shipping mode`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2)  as total_profit
from supply_chain
group by `shipping mode`
order by total_sales desc;

#Late Delivery Analysis by Shipping Mode
select
`shipping mode`,
count(distinct `order id`) as total_orders,
count(distinct case
				when `delivery status` = 'late delivery'
                then `order id` end) as late_orders,
round(count(distinct case
				when `delivery status`= 'late delivery'
                then `order id` end) *100.0 /
                count(distinct `order id`),2) as late_delivery_pct
from supply_chain
group by `shipping mode`
order by late_delivery_pct desc;

#Late Delivery Analysis by Order Region
select
`order region`,
count(distinct `order id`) as total_orders,
count(distinct case
				when `delivery status` = 'late delivery'
                then `order id` end) as late_orders,
round(count(distinct case
				when `delivery status`= 'late delivery'
                then `order id` end) *100.0 /
                count(distinct `order id`),2) as late_delivery_pct
from supply_chain
group by `order region`
order by late_delivery_pct desc;

#Sales and Profit by Customer Segment.
select
`customer segment`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `customer segment`
order by total_sales desc;

#Late Delivery Analysis by Customer Segment
select
`Customer Segment`,
count(distinct `order id`) as total_orders,
count(distinct case
				when `delivery status` = 'late delivery'
                then `order id` end) as late_orders,
round(count(distinct case
				when `delivery status`= 'late delivery'
                then `order id` end) *100.0 /
                count(distinct `order id`),2) as late_delivery_pct
from supply_chain
group by `Customer Segment`
order by late_delivery_pct desc;

#Sales and Profit by Market
select
`market`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `market`
order by total_sales desc;

#Average Sales per Order by Market
select
`market`,
count(distinct `order id`) as total_orders,
round(sum(sales)/count(distinct `order id`),2) as total_sales
from supply_chain
group by `market`
order by total_sales desc;

#Sales and Profit by Product Category
select
`category name`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `category name`
order by total_sales desc;

#Order Volume and Sales by Order Year
select 
year(order_date) as year,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by year(order_date)
order by year;

#Monthly Sales Trend
select 
year(order_date) as order_year,
month(order_date) as order_month,
monthname(order_date) as month_name,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by 
year(order_date),
month(order_date),
monthname(order_date)
order by 
order_year,
order_month;

#Top 10 Products by Quantity Sold
select
`product name`,
sum(`order item quantity`) as total_qnt_sold,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales
from supply_chain
group by `product name`
order by total_qnt_sold desc
limit 10;

#Profit Margin by Product Category
select 
`category name`,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit,
round(sum(`order profit per order`)*100.0/sum(sales),2) as total_profit_pct
from supply_chain
group by `category name`
order by total_profit_pct desc;

#Average Delivery Days by Shipping Mode
select
    `shipping mode`,
    count(*) as total_orders,
    round(avg(actual_days), 2) as avg_actual_days,
    round(avg(scheduled_days), 2) as avg_scheduled_days
from (
    select
        `order id`,
        `shipping mode`,
        max(`days for shipping (real)`) as actual_days,
        max(`days for shipment (scheduled)`) as scheduled_days
    from supply_chain
    group by `order id`, `shipping mode`
) as order_data
group by `shipping mode`
order by avg_actual_days;

#Actual vs Scheduled Shipping Days
select
`shipping mode`,
count(distinct `order id`) as total_orders,
count(distinct case
			when `Days for shipping (real)` >
            `Days for shipment (scheduled)`
            then `order id` end) as delayed_order,
round(count(distinct case
			when `Days for shipping (real)` >
            `Days for shipment (scheduled)`
            then `order id` end ) *100.0 /count(distinct`order id`),2) as delayed_order_pct
from supply_chain
group by `shipping mode`
order by delayed_order_pct desc;

#Top 10 Customers by Sales
select
`customer id`,
`customer fname`,
`customer lname`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by 
`customer id`,
`customer fname`,
`customer lname`
order by total_sales desc
limit 10;

#Top 10 States by Sales
select
`order state`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `order state`
order by total_sales desc
limit 10;

#Sales and Profit by Order City
select
`order city`,
count(distinct `order id`) as total_orders,
round(sum(sales),2) as total_sales,
round(sum(`order profit per order`),2) as total_profit
from supply_chain
group by `order city`
order by total_sales desc
limit 10;










