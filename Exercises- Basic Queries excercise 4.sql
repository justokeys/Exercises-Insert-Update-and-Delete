/*
What is the product name(s) of the most expensive products? HINT: Find the
max price in a subquery and then use that value to find products whose price
equals that value
*/
select
ProductName, UnitPrice
from
northwind.products
where
UnitPrice = (select max(UnitPrice) from products);

/*
What is the order id, shipping name and shipping address of all orders shipped via
"Federal Shipping"? HINT: Find the shipper id of "Federal Shipping" in a subquery
and then use that value to find the orders that used that shippe
*/

select
OrderID
,ShipName,
ShipAddress
from 
northwind.orders
where
ShipVia = (select shipperId 
from 
northwind.shippers 
where 
CompanyName = "Federal Shipping");

/*
What are the order ids of the orders that ordered "Sasquatch Ale"? HINT: Find
the product id of "Sasquatch Ale" in a subquery and then use that value to find
the matching orders from the `order details` table. Because the `order details`
table has a space in its name, you will need to surround it with back ticks in the
FROM clause.
*/

select 
OrderID
from
northwind.`order details`
where ProductID = (select ProductID from northwind.products where ProductName = "Sasquatch Ale");

/*
What is the name of the employee that sold order 10266?
*/

select
FirstName,
LastName,
EmployeeID
from
northwind.employees
where 
 EmployeeID = ( select EmployeeID from northwind.orders where OrderID = 10266);

/*
What is the name of the customer that bought order 10266?
*/

select
CustomerID,
ContactName
from
northwind.customers
where
CustomerID = (select CustomerID from northwind.orders where OrderID = 10266);

-- join
select
c.CustomerID,
c.contactName,
c.CompanyName,
o.orderid,
p.productid,
p.productname

from 
northwind.customers c
join
orders o on o.CustomerID = c.CustomerID
join `order details` od on (od.orderid = o.orderid)
join products p on od.productid = p.productid
where 
od.OrderID = 10266;



