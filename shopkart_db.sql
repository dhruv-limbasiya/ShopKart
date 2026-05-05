CREATE DATABASE shopkart_db;
USE shopkart_db;

# Create tables
# Customer
Create table customers (
 customer_id int primary key,
 customer_name varchar(100),
 gender varchar(10),
 city varchar(50),
 signup_date date
);

insert into customers values
(1,'Rahul Sharma','Male','Delhi','2022-01-10'), 
(2,'Priya Mehta','Female','Mumbai','2021-05-20'),
(3,'Amit Patel','Male','Ahmedabad','2023-02-14'), 
(4,'Sneha Reddy','Female','Hyderabad','2022-11-01'), 
(5,'Karan Verma','Male','Delhi','2020-08-18'), 
(6,'Neha Nair','Female','Chennai','2021-09-09'), 
(7,'Rohit Gupta','Male','Pune','2023-03-12'), 
(8,'Anjali Singh','Female','Bangalore','2022-06-25');

Create table categories (
 category_id int primary key,
 category_name varchar(50)
);

insert into categories values 
(1,'Electronics'),
(2,'Fashion'),
(3,'Home Appliances');

# Product 
create table products (
 product_id int primary key,
 product_name varchar(100),
 category_id int,
 price decimal(10,2),
 cost decimal(10,2),
 foreign key (category_id) references categories(category_id)
);

insert into products values
(101, 'Laptop', 1, 80000, 65000),
(102, 'Mobile', 1, 30000, 22000),
(103, 'Headphones', 1, 2000, 1200),
(104, 'T-Shirt', 2, 800, 300),
(105, 'Jeans', 2, 2000, 900),
(106, 'Microwave', 3, 7000, 5000),
(107, 'Refrigerator', 3, 30000, 24000),
(108, 'Air Conditioner', 3, 45000, 35000);


# Order
create table orders (
order_id int primary key,
customer_id int,
order_date date,
city varchar(50),
order_status varchar(20),
foreign key (customer_id) references customers(customer_id)
);

insert into orders values
(1001, 1, '2024-01-10', 'Delhi', 'Delivered'),
(1002, 2, '2024-01-11', 'Mumbai', 'Delivered'),
(1003, 3, '2024-01-12', 'Ahmedabad', 'Cancelled'),
(1004, 4, '2024-01-13', 'Hyderabad', 'Delivered'),
(1005, 5, '2024-01-15', 'Delhi', 'Delivered'),
(1006, 6, '2024-01-16', 'Chennai', 'Pending'),
(1007, 1, '2024-02-02', 'Delhi', 'Delivered'),
(1008, 7, '2024-02-05', 'Pune', 'Delivered'),
(1009, 8, '2024-02-08', 'Bangalore', 'Delivered'),
(1010, 2, '2024-02-10', 'Mumbai', 'Cancelled');

# Order Items
create table order_items (
order_item_id int primary key,
order_id int,
product_id int,
quantity int,
foreign key (order_id) references orders(order_id),
foreign key (product_id) references products(product_id)
);

insert into order_items values
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 3),
(5, 1004, 106, 1),
(6, 1005, 105, 2),
(7, 1005, 104, 1),
(8, 1006, 102, 1),
(9, 1007, 108, 1),
(10, 1008, 103, 3),
(11, 1009, 107, 1),
(12, 1010, 104, 2);

# Basic Exploration Queries
# Q1.Customers from Delhi
select * from customers
where city = 'Delhi';

# Q2. Latest 5 Orders
select * from orders
order by order_date desc 
limit 5;

# Q3. Top 3 Expensive Products
select * from products
order by price desc
limit 3;   


# Aggregation Thinking
# Q4. Total Number of Orders
select count(order_id) as count_order
from orders;

# Q5. Total Quantity Sold Per Product
SELECT product_id,
SUM(quantity) AS total_quantity_sold
FROM order_items
GROUP BY product_id;

#Q 6. Cities with More Than 2 Orders
SELECT city, 
COUNT(order_id) AS total_orders
FROM orders
GROUP BY city
HAVING COUNT(order_id) > 2;


# Join-Based Real Analysis 
#Q7. — Customer Name with OrderID
select c.customer_name, o.order_id
from customers c
join orders o on c.customer_id = o.customer_id;

#Q8. — Product Name in Each Order
select o.order_id, p.product_name
from orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

# Q9. — Total Quantity Per Customer
SELECT 
    c.customer_name,
    SUM(oi.quantity) AS total_quantity_purchased
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_items oi 
    ON o.order_id = oi.order_id
GROUP BY c.customer_name;