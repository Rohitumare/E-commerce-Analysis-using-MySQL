# ---------------------------------------------------------- E-commerce Analysis ----------------------------------------------------------
# Using CLASSICMODELS Dataset

# Basic SELECT queries problems 
# Q1. List all customers from the customers table.
select * from customers;

# Q2. Show the names of all employees.
select * from employees;
select firstname, lastname from employees;

# Q3. Retrieve all products with a price greater than 50
select * from products;
select * 
from products
where msrp > 50;

# Q4. Display the customer names and their corresponding countries.
select * from customers;
select contactlastname, contactfirstname, country
from customers;

# Q5. Show the product name and quantity in stock for each product.
select * from products;
select productname, quantityinstock
from products;


# WHERE Clause problems
# Q1. Find all orders placed after January 1, 2005.
select * from orders;
select * 
from orders
where shippedDate > "2005-01-01";

# Q2. List customers from the USA only.
select * from customers;
select * 
from customers
where country = "USA";

# Q3. Show all products in the Motorcycles product line.
select * from products;
select * 
from products
where productline = "Motorcycles";

# Q4. Find employees who report to employee number 1143.
select * from employees;
select * 
from employees 
where reportsto = 1143;

# Q5. List customers whose names start with "A".
select * from customers;
select * 
from customers
where contactFirstName LIKE "A%";


# JOIN Operations Practice
# Q1. Get the names of customers who placed orders, along with the order dates.
select * from customers;
select * from orders;
select c.customernumber, c.contactFirstName, c.contactLastName, o.orderDate, o.status
from customers AS c
INNER JOIN orders AS o
ON c.customerNumber = o.customerNumber
order by customernumber;

# Q2. List all orders with the customer name.
select * from orders;
select * from customers;
select orders.*, customers.*
from orders
JOIN customers
ON orders.customerNumber = customers.customernumber;

# Q3. Show each product ordered along with the quantity ordered.
select * from products;
select * from orderdetails;
select p.productCode, p.productname, p.quantityInStock, o.quantityOrdered, o.ordernumber
from products AS p
inner join orderdetails AS o
USING (productcode);

# Q4. Display customer names and their payments (amount and date).
select * from customers;
select * from payments;
select customers.contactFirstName, customers.contactlastname, payments.paymentDate, payments.amount
from customers
INNER JOIN payments
ON customers.customerNumber = payments.customerNumber;

# Q5. Retrieve orders with customer names and their shipping address.
select * from customers;
select * from orders;
select customers.*, orders.*
from customers 
inner join orders
using (customernumber);


# GROUP BY and AGGREGATION
# Q1. Count how many customers are in each country.
select * from customers;
select country, count(*) AS Customer_count
from customers
group by country;

# Q2. Show the total amount paid by each customer.
select * from orderdetails;
select ordernumber, sum(priceeach*quantityordered)
from orderdetails
group by ordernumber;

# Q3. Find the average product price per product line.
select * from products;
select productline, productname, round(avg(msrp)) as Avg_Price
from products
group by productline, productname;

# Q4. List the total number of orders placed each year.
select * from orders;
select year(orderdate), count(*)
from orders
group by year(orderdate);

# Q5. Find the top 5 customers with the highest total payments.
select * from payments;
select customernumber, max(amount) AS Total_payment
from payments
group by customerNumber
order by Total_payment desc
limit 5;


# Subqueries
# Q1. Find the product with the highest price.
select * from products;
select productline, productname, msrp
from products
where msrp = (
	select max(msrp) 
    from products
    );

# Q2. Show customers who haven't placed any orders.
select * from customers;
select customers.*, orders.ordernumber
from customers
LEFT JOIN orders
using (customernumber)
where ordernumber = (
	select (ordernumber)
    from orders
    ); -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
    
select * from orders;
select customernumber, contactlastname, contactfirstname
from customers
where customernumber NOT IN (
	select Distinct customernumber
    from orders
    );

# Q3. List employees who don't manage any customers.
select * from employees;
select * from customers;
select salesrepemployeenumber from customers 
where salesRepEmployeeNumber = 1370;

select * 
from employees
where employeeNumber NOT IN (
	select Distinct salesRepEmployeeNumber
    from customers
    where salesRepEmployeeNumber IS NOT NULL
    );

# Q4. Find orders that include more than 5 products.
select * from orders;
select * from orderdetails;

select ordernumber, count(*)
from orderdetails
group by orderNumber
having count(*)>=5;

select *
from orders
where ordernumber IN (
	select ordernumber
	from orderdetails
	group by orderNumber
	having count(*)>=5
    ); -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --

# Q5. Get all customers who paid more than the average payment amount.
select * from customers;
select * from payments;
select *
from customers
where customernumber IN (
	select customernumber
    from payments
    group by customerNumber
    having sum(amount) > (
		select avg(amount) 
		from payments
		) 
    ); -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
    

# ADVANCED QUERIES 
# Q1. Find the employee who handled the most orders.
select * from customers;
select * from orders;

select salesRepEmployeeNumber
from customers
where customernumber IN (
	select customernumber
    from orders
    group by customerNumber
    having max(ordernumber)
    );
    
SELECT 
    e.employeeNumber,
    e.firstName,
    e.lastName,
    COUNT(o.orderNumber) AS totalOrders
FROM employees e
JOIN customers c ON e.employeeNumber = c.salesRepEmployeeNumber
JOIN orders o ON c.customerNumber = o.customerNumber
GROUP BY e.employeeNumber
ORDER BY totalOrders DESC;

# Q2. Retrieve all orders where the total order value exceeds $10,000.
select * from orderdetails;

select ordernumber, sum(quantityOrdered*priceeach) as total_value
from orderdetails
group by ordernumber
having total_value > 10000;

# Q3. List the customers who ordered every product from a specific product line.
select * from customers;
select * from orders;
select * from orderdetails;
select * from products;

select c.customerNumber, c.contactLastName, c.contactFirstName, p.productLine, p.productname, p.productcode
from customers as c
JOIN orders as o
using (customernumber)
JOIN orderdetails as od
using (ordernumber)
Join products as p
using (productcode)
where p.productLine = "classic cars"
group by c.customerNumber, c.contactLastName, c.contactFirstName, p.productLine, p.productname, p.productcode
having COUNT(p.productCode) = (
	select count(productCode)
    from products
    where productline = "classic cars"
    );

