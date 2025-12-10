use mydata;
drop table if exists customers;
CREATE TABLE customers (
    CustomerID INT,
    Name VARCHAR(50),
    Age VARCHAR(10), 
    Country VARCHAR(20),
    Email VARCHAR(50),
    JoinDate VARCHAR(20),
    Amount VARCHAR(20)
);

INSERT INTO customers VALUES
(101,'Anity','28','USA','anity@gmail.com','2024-01-15','350'),
(102,'Smith',NULL,'usa','janesmith@yahoo.com','2024/02/20','200'),
(103,'Bob Johnson','35','UK','bob.johnson@gmail.com','15-03-2024','150'),
(104,'Yogendra sinha','30','india','yogendras@outlook.com','2024-03-22',NULL),
(105,'Charlie Brown','40','Canada',NULL,'2024-04-10','400'),
(106,'Davis john','27','russia','john.davis@gmail.com','2024-04-15','450'),
(107,'Anity','28','USA','anity@gmail.com','2024-01-15','350'),
(108,'Mike Wilson','thirty','USA','mike.wilson@gmail.com','2024-05-05','200'),
(109,'Sarah Lee','32','Usa','sarahlee@gmail','2024-05-10','300'),
(110,'Anna Scott','29','UK','annascott@gmail.com','2024-05-15','250');
-- fix null age
select AVG(Age)
from customers;
update customers
set Age='25'
where Age is null;

update customers
set Age='null'
where Age not regexp '[0-9]+$';

update customers
set Age='30'
where Age = 'null';

-- fix null email
update customers
set Email='unknown'
where Email is null;

-- fix standarization of country
update customers
set Country=upper(Country);

-- fix null amount
update customers
set Amount='247'
where Amount is null;

-- fix wrong date formate
UPDATE customers
SET JoinDate = STR_TO_DATE(JoinDate, '%Y/%m/%d')
WHERE JoinDate LIKE '%/%/%';

UPDATE customers
SET JoinDate = STR_TO_DATE(JoinDate, '%d-%m-%Y')
WHERE JoinDate LIKE '__-__-____';

ALTER TABLE customers
MODIFY JoinDate DATE;

DELETE c1 FROM customers c1
INNER JOIN customers c2 
WHERE c1.CustomerID > c2.CustomerID
AND c1.Name = c2.Name
AND c1.Age <=> c2.Age
AND c1.Country = c2.Country
AND c1.Email <=> c2.Email
AND c1.JoinDate <=> c2.JoinDate
AND c1.Amount <=> c2.Amount;

-- Country having highest total amount value
select Country, sum(Amount) as highest
from customers
group by Country
order by highest desc
limit 1; 

-- Country having hihest average age
select Country, avg(Age) as highest
from customers
group by Country
order by highest desc 
limit 1;

-- customer having highest purchase amount
select CustomerID,Name,Age,Country,Email,Amount
from customers
order by Amount desc
limit 1;

-- How many customers joined in february 2024
select  count(*) as highest
from customers
where JoinDate>'2024-02-01'
and JoinDate<'2024-03-01';

select*from customers;