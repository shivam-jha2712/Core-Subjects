-- Concept of 
create table product
(
	product_code int,
	product_name varchar(50),
	price        float,
	released_date date
);

-- Concept of 
select * from product;

-- Concept of 
INSERT INTO product (product_code, product_name, price, released_date) 
VALUES 
    (1, 'iPhone 17', 999.5, TO_DATE('22-08-2025', 'DD-MM-YYYY')),
    (2, 'Mackbook Pro', 2499.5, TO_DATE('17-11-2020', 'DD-MM-YYYY')),
    (3, 'AirPods', 399.5, TO_DATE('23-02-2021', 'DD-MM-YYYY'));

-- Concept of 
select * from product
where price < 1000;

-- Concept of 
select product_name from product 
where price < 1000;

-- Concept of 
select product_code from product;

-- Concept of 
select * from product 
where to_char(released_date, 'yyyy') = '2020';

-- Concept of extract
select * from products
when extract(year from released_date) = '2020';

-- Concept of alias
select product_name as products from product
where price > 1000;

select product_name as products from product as prod;

-- Concept of Count function
select count(*) from product;

-- Concept of Sum function
select sum(price) from product;

-- Concept of Avg function
select avg(price) from product;

-- Concept of Update and Modify Data
update product
set price = 1000
where product_name = 'iPhone 17';

select * from product;

-- Concept of Update and Modify multiple Data elements
update product
set price = 1100, released_date = to_date('2026-01-01', 'yyyy-mm-dd') 
where product_name = 'iPhone 17';

-- Concept of Update and Modify data if some mistake in where/condition/filtering clause.
update product
set product_code = 1; -- Results in updation of three rows

select * from product; 

-- Concept of Update and Modify data to update alike values altogether
update product
set price = 2799
where product_name like 'Mac%';

update product
set price = 999.5
where product_name like '%17%';

select * from product; 


-- Concept of Deletion using queries
delete from product
where product_name like '%iPhone%';

select * from product; 

delete from product
where product_name not like '%iPhone%';

delete from product;

truncate table products;


-- Concept of how to Create a Backup
create table products_bkp
as
select * from product;

-- select * from products_bkp;

create table products_bkp_struct
as
select * from product
where 1 = 2 ;  -- a false condition results in creation of only structure and no data.

-- select * from products_bkp_struct;


-- Concept of removing a table;
drop table products_bkp;

select * from products_bkp;

drop table if exists products_bkp;

-- Concept of Modifying a table
alter table products_bkp rename to products; -- droped table ko dobara se le aaye bana ke wapis se

alter table product rename column product_code to product_id;

alter table product alter column product_id type float;

select * from product;
select * from products_bkp;
select * from products_bkp_struct;

-- Concept of Primary Key Constraint
drop table if exists product;
create table product
(
	product_code int primary key,
	product_name varchar(50),
	price        float,
	released_date date
);

INSERT INTO product (product_code, product_name, price, released_date) 
VALUES 
    (1, 'iPhone 17', 999.5, TO_DATE('22-08-2025', 'DD-MM-YYYY')),
    (2, 'Mackbook Pro', 2499.5, TO_DATE('17-11-2020', 'DD-MM-YYYY')),
    (3, 'AirPods', 399.5, TO_DATE('23-02-2021', 'DD-MM-YYYY'));

select * from product;


-- Concept of Composite key constraints
drop table if exists product;
create table product
(
	product_code int,
	product_name varchar(50),
	price        float,
	released_date date,
	constraint pk_product primary key (product_code, product_name)
);

-- Concept of Identity constraints
drop table if exists product;
create table product
(
	product_code int generated always as identity,
	product_name varchar(50),
	price        float,
	released_date date,
	constraint pk_product primary key (product_code)
);

INSERT INTO product (product_code, product_name, price, released_date) 
VALUES 
    (default, 'iPhone 17', 999.5, TO_DATE('22-08-2025', 'DD-MM-YYYY')),
    (default, 'Mackbook Pro', 2499.5, TO_DATE('17-11-2020', 'DD-MM-YYYY')),
    (default, 'AirPods', 399.5, TO_DATE('23-02-2021', 'DD-MM-YYYY'));

select * from product;


-- Concept of Foreign key
drop table if exists sales_order;
create table sales_order
(
	order_id int generated always as identity primary key,
	order_date date,
	quantity int,
	prod_id int references product(product_code),
	status varchar(30)
);

INSERT INTO sales_order (order_id, order_date, quantity, prod_id,status) 
VALUES 
    (default, TO_DATE('22-08-2025', 'DD-MM-YYYY'),2,1,'Completed');

INSERT INTO sales_order (order_id, order_date, quantity, prod_id,status) 
VALUES     
	(default, TO_DATE('17-11-2020', 'DD-MM-YYYY'),1,2,'Pending');


INSERT INTO sales_order (order_id, order_date, quantity, prod_id,status) 
VALUES 	
	(default,  TO_DATE('23-02-2021', 'DD-MM-YYYY'),1,15,'Completed');

select * from product;
select * from sales_order;

-- Concept of Inner Join
drop table eurpoean_countries;
drop table asian_countries;
CREATE TABLE eurpoean_countries (
    country VARCHAR(100),
    continent VARCHAR(50)
);

CREATE TABLE asian_countries (
    country VARCHAR(100),
    continent VARCHAR(50)
);

INSERT INTO asian_countries (country, continent) VALUES
('Japan', 'Asia'),
('China', 'Asia'),
('India', 'Asia'),
('South Korea', 'Asia'),
('Russia', 'Asia'),
('Turkey', 'Asia');


INSERT INTO eurpoean_countries (country, continent) VALUES
('France', 'Europe'),
('Germany', 'Europe'),
('Italy', 'Europe'),
('United Kingdom', 'Europe'),
('Russia', 'Europe'),
('Turkey', 'Europe');

select * from eurpoean_countries; 
select * from asian_countries; 

-- Find the countries in both asia and  europe;

select *
from eurpoean_countries ec inner join asian_countries ac on ac.country = ec.country;

-- if delete common country from any one of the tables then the above query will fetch only the availble common country in both the tables.
delete from eurpoean_countries
where country = 'Russia';

delete from asian_countries
where country = 'India';



