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

-- 6. For Orders purchasing more than 1 item, how many are still not completed.
select count(*) as non_completed_orders_more_than_one
from sales_order
where quantity > 1 and lower(status) <> 'completed'; 

-- 7. Find the total no of orders corresponding to each delivery status by ignoring the case in deleivery status.
-- Status with highest number of orders should be at the top
select lower(status) , count(*) as orders_delivery_status_sorted 
from sales_order 
group by lower(status)
order by orders_delivery_status_sorted desc; 

-- Or this same could be solved using the subquery -- which basically implies a query inside a query;
select updated_status , count(*) as orders_delivery_status_sorted 
from (select status 
		, case when status = 'completed'
					then 'Completed'
				else status
			end as updated_status
	from sales_order) sq
group by updated_status
order by orders_delivery_status_sorted desc; 

-- 8. Write a query to identify the total products purchased by each customer
Select sum(quantity) as order_quantity_by_each_customer, c.name
from sales_order so
inner join customers c on c.id = so.customer_id
group by c.name;

-- 9. Display the total sales and average sales done each day
Select order_date, sum(price*quantity) as total_sales_per_day, avg(price*quantity) as average_sales_each_day
from sales_order so
inner join products p on p.id = so.prod_id
group by order_date
order by order_date;

-- 10. Display the customer name, employee name and 
-- total sale amount of all orders which are either on hold or pending.
Select c.name as customer_name, e.name as employee_name, sum(p.price*so.quantity) as total_sale_amount
from sales_order so
inner  join customers c on c.id = so.customer_id
inner join employees e on e.id = so.emp_id
inner join products p on p.id = so.prod_id
where so.status in ('On Hold', 'Pending')
group by c.name, e.name;

-- 11. Fetch all the orders which were neither completed/pending 
-- or were handled by the employee Abrar. 
-- Display employee name and all details of order.

Select  e.name as employee_name,so.* 
from sales_order so
inner join employees e on e.id = so.emp_id
where lower(e.name) like 'abrar' or lower(status) not in ('completed', 'pending'); 


-- 12. Fetch the orders which cost more than 2000 but did not include the macbook pro. 
-- Print the total sale amount as well.

Select so.*, (quantity*price) as total_cost
from sales_order so
join products p on p.id = so.prod_id
where (quantity*price) > 2000
and lower(p.name) not like '%macbook%';
