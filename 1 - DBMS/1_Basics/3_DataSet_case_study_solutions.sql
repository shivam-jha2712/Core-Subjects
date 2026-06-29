SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM employees;
SELECT * FROM sales_order;

-- 1. Find Total No of Products Sold
select sum(quantity) as total_sold_products from sales_order;

-- 2. Find orders which are other than completed, display the available delivery status's
Select status as delivery_status from sales_order
where status not like '%ompleted';

Select status as delivery_status from sales_order
where status not in ('Completed','completed');

-- If you want to have the case agnostic value then you can also do it using 'upper' and 'lower' keywords
Select status as delivery_status from sales_order
where lower(status) <> 'completed';
-- or
-- where upper(status) <> 'COMPLETED';


-- If you want to have only the status which are 'Completed' and not the repetition of them - use distinct keyword.
Select distinct status as delivery_status from sales_order
where status in ('Completed','completed');


-- 3. Display the order_id, order_date and product_name for all the completed orders.
Select order_id, order_date, name 
from sales_order so inner join products p on p.id = so.prod_id
where lower(so.status) = 'completed';

-- 4. Sort the above query to show the earliest orders at the top. 
-- Also display the customer who purchased these orders.
Select order_id, order_date, p.name as product_name, c.name as customer_name
from sales_order so 
inner join products p on p.id = so.prod_id
inner join customers c on so.customer_id = c.id
where lower(so.status) = 'completed'
order by so.order_date asc;

-- if Order By has no specified value of order by it will sort it in ascending fashion itself.


-- 5. Display the total no of orders corresponding to each delivery status;
Select count(*) as total_order, status
from sales_order
group by status;
