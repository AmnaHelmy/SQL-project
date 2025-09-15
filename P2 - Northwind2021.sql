--Display list of all Customers
select * from Customer

--Display list of Customers FirstName, LastName, Phone who live in Mexico
select FirstName + ' ' + LastName, Phone from Customer
where Country = 'Mexico'

--For products with prices over 50$, display the product name, package and price after Taxes. 
--Note: taxes = %15;
select ProductName, Package, (UnitPrice * 1.15) as "price + 15% taxes" from Product
where UnitPrice > 50

--For suppliers, outside 'USA' and 'UK', display a list of company name, city and phone.
select CompanyName, City, Phone from Supplier
where Country not in ('USA', 'UK')

--For suppliers located in 'USA', display a list of company name, product names and unitPrice sorted Alphabetically.
select CompanyName, ProductName, unitPrice from Supplier s
join Product p on s.Id = p.SupplierId
where Country in ('USA')
order by CompanyName 

--For each customer, display a list of customer full name and how many orders he made 
--and how much he totally paid.
select FirstName + ' ' + LastName as "Full name", count(*) as "No of orders", sum(TotalAmount) as "Totally paid" 
from Customer 
join Orders on Customer.Id = Orders.CustomerId
group by FirstName, LastName

--For suppliers, who supplied more than 5 products, display a list of company name and how many products it supplied
--sorted by the number of products in descending order.  
select CompanyName, count(*) as "No of products" from Supplier s
join Product p on s.Id = p.SupplierId
group by CompanyName
having count(*) > 5
order by count(*) desc
-- No Company supplied more than 5 products


--Display a top 5 list of the most expensive products.
select top 5 ProductName, UnitPrice from Product
order by UnitPrice desc

--Display a list of the top 3 best-selling products.
select top 3 WITH TIES ProductName, count(*) as "No of items sold" from OrderItem oi
join Product p on p.Id = oi.ProductId
group by ProductName
order by count(*) desc

--Display a list of products with prices more than the average price.
select ProductName, UnitPrice from Product
where UnitPrice > (select avg (UnitPrice) from Product)

--Display a list of customers who bought one or more products that Mr 'Horst' already bought.
select DISTINCT FirstName, LastName from Customer c
join Orders o on c.Id = o.CustomerId
join OrderItem oi on o.Id = oi.OrderId
where oi.ProductId in (select DISTINCT oi.ProductId from Customer c
join Orders o on c.Id = o.CustomerId
join OrderItem oi on o.Id = oi.OrderId and FirstName = 'Horst') 