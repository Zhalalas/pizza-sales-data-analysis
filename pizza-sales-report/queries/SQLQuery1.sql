select sum(total_price) as total from pizza_sales1
select * from pizza_sales1
select sum(total_price) / count(distinct order_id) as average_value from pizza_sales1
select sum(quantity) as total_pizzas_sold from pizza_sales1
select count(distinct order_id) as total_orders from pizza_sales1
select cast(cast(sum(quantity) as decimal(10,2)) / cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2)) as average_pizzas_per_order from pizza_sales1
select datename(DW, order_date) as order_day, count(distinct order_id) as total_orders from pizza_sales1
group by datename(DW, order_date)
select datename(month, order_date) as order_month, count(distinct order_id) as total_orders from pizza_sales1
group by datename(month, order_date)
order by total_orders desc
select pizza_category, sum(total_price) * 100 / (select sum(total_price) from pizza_sales1) as pct from pizza_sales1
where month(order_date) = 1
group by pizza_category
select pizza_size, cast(sum(total_price) * 100 / (select sum(total_price) from pizza_sales1) as decimal(10,2)) as pct from pizza_sales1
group by pizza_size
select top 5 pizza_name, sum(total_price) as total_revenue from pizza_sales1
group by pizza_name
order by total_revenue asc
select top 5 pizza_name, sum(quantity) as total_quantity from pizza_sales1
group by pizza_name
order by total_quantity desc
select top 5 pizza_name, count(distinct order_id) as total_orders from pizza_sales1
group by pizza_name
order by total_orders asc