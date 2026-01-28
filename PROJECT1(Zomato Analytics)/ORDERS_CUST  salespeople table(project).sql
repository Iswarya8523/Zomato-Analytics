use Zomato_Analytics;
CREATE TABLE Salespeople (
    snum INT PRIMARY KEY,
    sname VARCHAR(20),
    city VARCHAR(20),
    comm DECIMAL(4,2)
);
INSERT INTO Salespeople VALUES (1001, 'Peel',   'London',    0.12);
INSERT INTO Salespeople VALUES (1002, 'Serres', 'San Jose',  0.13);
INSERT INTO Salespeople VALUES (1003, 'Axelrod','New York',  0.10);
INSERT INTO Salespeople VALUES (1004, 'Motika', 'London',    0.11);
INSERT INTO Salespeople VALUES (1007, 'Rafkin', 'Barcelona', 0.15);
SELECT * FROM Salespeople;

#---Q2---#
create table customers(
    cnum int primary key,
    cname varchar(20),
    city varchar(20),
    rating int,
    snum int,
    foreign key (snum) references salespeople(snum)
);
INSERT INTO Customers VALUES (2001, 'Hoffman','London',  100, 1001);
INSERT INTO Customers VALUES (2002, 'Giovanni', 'Rome',    200, 1003);
INSERT INTO Customers VALUES (2003, 'Liu','San Jose',300, 1002);
INSERT INTO Customers VALUES (2004, 'Grass','Berlin',  100, 1002);
INSERT INTO Customers VALUES (2006, 'Clemens','London',  300, 1007);
INSERT INTO Customers VALUES (2007, 'Pereira','Rome',    100, 1004);
INSERT INTO Customers VALUES (2008, 'James', 'London',  200, 1007);
select*from customers;
drop table customers;
#---Q3--#
CREATE TABLE Orders (
    onum INT PRIMARY KEY,
    amt decimal(10,2),
    odate date,
    cnum int,
    snum int ,
    foreign key(snum) references salespeople(snum),
    foreign key(cnum) references cust(cnum)
);
insert into orders values 
(3001, 18.69, "1994-10-03" , 2008 , 1007),
(3002, 1900.10, "1994-10-03" , 2007, 1004),
(3003, 767.19, "1994-10-03", 2001,1001),
(3005, 5160.45, "1994-10-03", 2003, 1002),
(3006, 1098.16, "1994-10-04", 2008, 1007),
(3007, 75.75, "1994-10-05", 2004, 1002),
(3008, 4723.00,"1994-10-05", 2006, 1001),
(3009, 1713.23, "1994-10-04", 2002,1003),
(3010, 1309.95, "1994-10-06", 2004, 1002),
(3011, 9891.88, "1994-10-06", 2006, 1001);
select*from orders;

#----Q4---#
select s. sname as "Salesperson", c.cname as "Customer", s.city as "City"
from salespeople s
join customers c on s.city = c.city;

#---Q5--#
select cname, sname
from customers
join Salespeople on customers.snum = salespeople.snum;


#---Q6---#
SELECT 
    o.onum AS "Order No", 
    c.cname AS "Customer", 
    s.sname AS "Salesperson", 
    c.city AS "Cust City", 
    s.city AS "Sales City"
FROM orders o
JOIN customers c ON o.cnum = c.cnum
JOIN salespeople s ON o.snum = s.snum
WHERE c.city <> s.city; 

#---Q7---#
 select o.onum as "Order No",
        c.cname as "Customer"
 from orders o
 join customers c on o.cnum = c.cnum;
 
 #---Q8---#
 SELECT 
    a.cname AS "Customer 1", 
    b.cname AS "Customer 2", 
    a.rating AS "Rating"
FROM customers a
JOIN customers b ON a.rating = b.rating
WHERE a.cnum < b.cnum;

#---Q9---#
 SELECT 
    a.cname AS "Customer 1", 
    b.cname AS "Customer 2", 
    a.snum AS "Salesperson_ID"
FROM customers a
JOIN customers b ON a.snum = b.snum
WHERE a.cnum < b.cnum;

#---Q10---#
SELECT 
    a.sname AS "SalesPerson 1", 
    b.sname AS "SalesPerson 2", 
    a.city AS "city"
FROM salespeople a
JOIN salespeople b ON a.city = b.city
WHERE a.snum < b.snum;

#---Q11--#
SELECT o.*
FROM orders o
JOIN customers c ON o.snum = c.snum
WHERE c.cnum = 2008;

#--Q12---#
SELECT * FROM orders 
WHERE amt > (
    SELECT AVG(amt) 
    FROM orders 
    WHERE odate = '1994-10-04'
);

#---Q13---#
SELECT o.*, s.sname as "SalesPerson_Name", s.city as "City"
FROM orders o
join salespeople s on o.snum = s.snum
where s.city = "London";

#---Q14---#
select *from customers 
where cnum >  (
             select snum + 1000
             from salespeople 
             where sname = "Serres");

#---Q15---#
select count(cnum) as "Customer Count" 
from customers
where rating > (
                select Avg(rating)
                from customers
                where city = 'San Jose');
 
 #---Q16---#
 SELECT s.snum, s.sname, COUNT(c.cnum) AS "Total Customers"
FROM salespeople s
JOIN customers c ON s.snum = c.snum
GROUP BY s.snum, s.sname
HAVING COUNT(c.cnum) > 1;




