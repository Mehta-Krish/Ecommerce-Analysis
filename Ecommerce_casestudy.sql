use ecommerce_dataset;
select * from customers;
select * from orderdetails;
select * from orders;
select * from products;

-- Q1 High locations
select location, count(customer_id) number_of_customers from customers 
group by 1
order by 2 desc
limit 3;

-- Q2
with cust_base as (
select customer_id,
count(distinct order_id) NumberOfOrders 
from Orders
group by customer_id
) ,
cc as (
select NumberOfOrders, 
count(distinct customer_id) as CustomerCount, 
case when NumberOfOrders =1 then 'one-time buyer'
when NumberOfOrders between 2 and 4 then 'occcational shopper'
when NumberOfOrders >4 then 'Regular customer'
end 'customer_category'
from cust_base 
group by NumberOfOrders 
order by NumberOfOrders)

select customer_category, count(customer_category) from cc group by 1;



-- Q3
Select p.product_id, p.name,
floor(avg(d.quantity)) AvgQuantity, 
Sum(d.quantity* d.price_per_unit) as TotalRevenue 
from Orderdetails d join Products p
on d.product_id=p.product_id
group by 1,2 
having floor(avg(d.quantity)) = 2 
order by TotalRevenue desc;

select * from products;
-- Q4
select p.category, count(distinct o.customer_id) unique_customers
from products p 
join orderdetails od 
on p.product_id = od.product_id
join orders o
on o.order_id = od.order_id
group by 1
order by 2 desc;


-- Q5
with MonthlySales as(
select DATE_FORMAT(Order_date, '%Y-%m') as Month, 
sum(total_amount) as TotalSales
from Orders
group by Month) 

Select Month ,TotalSales,
Round((TotalSales - (Lag(TotalSales) over (Order by Month)))/ (Lag(TotalSales) over (Order by Month))* 100,2) As PercentChange
From MonthlySales ;

-- Q6
with Mov as(
select DATE_FORMAT(Order_date, '%Y-%m') as Month, 
round(avg(total_amount),2) as AvgOrderValue
from Orders
group by Month) 

Select Month ,AvgOrderValue,
Round((AvgOrderValue - (Lag(AvgOrderValue) over (Order by Month)))/ (Lag(AvgOrderValue) over (Order by Month))* 100,2) As 'ChangeInValue(%)'
From mov;

-- Q7
Select p.product_id, p.name, sum(d.quantity) SalesFrequency, avg(d.quantity)
from orderdetails d join products p
on d.product_id=p.product_id
group by 1,2
order by 3 desc 
limit 5;
select * from orderdetails;
-- Q8
SELECT p.Product_id, p.Name, 
count(distinct o.customer_id) UniqueCustomerCount
FROM Products p 
JOIN Orderdetails od 
on p.Product_id = od.Product_id 
JOIN Orders o 
on o.Order_id = od.Order_id 
GROUP BY p.product_id, p.name
HAVING count(distinct o.customer_id) < ((SELECT count(distinct customer_id) 
FROM Customers) * 0.40);

-- Q9
WITH new_cust_base as (
SELECT 
customer_id, 
DATE_FORMAT(min(order_date), '%Y-%m') FirstPurchaseMonth
FROM orders 
GROUP BY customer_id
) 

SELECT 
FirstPurchaseMonth,
count(distinct customer_id) TotalNewCustomers
FROM new_cust_base 
GROUP BY FirstPurchaseMonth 
ORDER BY FirstPurchaseMonth;

-- Q10
select date_format(order_date,'%Y-%m') Month, sum(total_amount) Totalsales
from orders 
group by 1
order  by 2 desc
limit 3;