CREATE DATABASE ecommerce;
USE ecommerce;
select * from ecommerce_sales;

select count(*) from ecommerce_sales;

select round(sum(Sales),2) as Total_Sales from ecommerce_sales;

select round(sum(profit),2) as total_Profit from ecommerce_sales;

ALTER TABLE ecommerce_sales
RENAME COLUMN `ï»¿Order ID` TO Order_ID;

select count(distinct Order_ID) as Total_Orders from ecommerce_sales;

select count(distinct 'Customer ID') as Total_Customer from ecommerce_sales;

select sum(Quantity) as Total_Quantity from ecommerce_sales;

select category,round(sum(sales),2) as Total_Sales from ecommerce_sales
group by Category
order by Total_Sales desc;

select category,round(sum(Profit),2) as Total_Profit from ecommerce_sales
group by Category
order by Total_Profit desc;

SELECT `Product Name`,SUM(Quantity) AS Total_Quantity,ROUND(SUM(Sales), 2) AS Total_Sales FROM ecommerce_sales
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

select `Product Name`,sum(quantity) as Total_Quantity,round(sum(Sales),2) as Total_Sales from ecommerce_sales
group by `Product Name`
order by Total_Sales asc limit 10;

select region,sum(sales) as total_sales from ecommerce_sales
group by region
order by total_sales;

select state, round(sum(Profit),2) as Total_Profit  from ecommerce_sales
group by state
order by Total_Profit;

select region,round(sum(Profit),2) as Total_Profit from ecommerce_sales
group by Region
order by Total_Profit;

select `Customer ID`,`Customer Name`, round(sum(Sales),2) as Total_Sales from ecommerce_sales
group by `Customer ID` ,`Customer Name`
order by Total_Sales desc limit 10;

select `Customer ID`,count(distinct `Order_ID`) as Total_Orders from ecommerce_sales
group by `Customer ID`
order by Total_Orders desc;