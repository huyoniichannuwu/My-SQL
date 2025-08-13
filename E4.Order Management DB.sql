create database DB04;
use db04;

-- bảng Category
create table Category
(
CategoryID char(3) primary key,
CategoryName varchar(30)
);
insert into Category
values
	('C01','Nong San'),
    ('C02','Thuy San'),
    ('C03','Gia Cam');

select * from Category;

-- Bảng product
create table Product
(
ProductID CHAR(3) primary key,
ProductName varchar(30),
UnitPrice double,
CategoryID char(3),
foreign key (CategoryID) references Category(CategoryID), 
check (UnitPrice > 0)
);
insert into Product values
	-- RAU
	('P01','rau muong',10000,'C01'),
    ('P02','rau lan',10000,'C01'),
    ('P03','rau den',10000,'C01'),
    ('P04','cai thia',10000,'C01'),
    ('P05','mong toi',10000,'C01'),
    ('P06','salad xoong',15000,'C01'),
    -- HAI SAN
    ('P07','ghe',30000,'C02'),
    ('P08','tom',30000,'C02'),
    ('P09','ca ngu',30000,'C02'),
    ('P10','oc huong',30000,'C02'),
    ('P11','ca duoi',30000,'C02'),
	-- GIA CAM
    ('P12','heo',20000,'C03'),
    ('P13','bo',20000,'C03'),
    ('P14','de',20000,'C03'),
    ('P15','cuu',20000,'C03'),
    ('P16','ga',20000,'C03');
select * from Product;

create table Customer
(
CustomerID char(3) primary key,
CustomerName varchar(30),
CustomerAddress varchar(30)
);
insert into Customer values
	('M01', 'Tralalero Tralala', 'Italy'),
    ('M02', 'Balerina Capuchinna', 'Italy'),
    ('M03', 'Tung Tung Tung Sahur', 'Italy'),
    ('M04', 'Quai Vat Banh Mi', 'VietNam'),
    ('M05', 'Huynh Gia Huy', 'VietNam');
select * from Customer;

-- Order table
create table Orders 
(
OrderID char(3) primary key,
OrderDate date,
RequiredDate date,
CustomerID char(3),
foreign key (CustomerID) references Customer(CustomerID)
);

insert into Orders values    -- 10 DON DAT HANG
	('O01','2025-4-18','2025-4-29','M01'),
    ('O02','2025-4-20','2025-4-29','M01'),
    ('O03','2025-4-18','2025-4-29','M02'),
    ('O04','2025-4-18','2025-4-29','M03'),
    ('O05','2025-4-18','2025-4-29','M03'),
    ('O06','2025-4-20','2025-4-29','M03'),
    ('O07','2025-4-22','2025-4-29','M04'),
    ('O08','2025-4-22','2025-4-29','M04'),
    ('O09','2025-4-30','2025-5-1','M05'),
    ('O10','2025-4-30','2025-5-1','M05');
    
    -- câu 1 Ktra thời không
    select *
    from Orders
    where Orderdate > RequiredDate ;
    
    -- (orderid,productid,quantity) 2-5 mat hang, 35 bộ
    create table OrderDetail
    (
    OrderID char(3),
    foreign key (OrderID) references Orders(OrderID),
    ProductID char (3),
    foreign key (ProductID) references Product(ProductID), 
    
    primary key (OrderID, ProductID),
    Orderquantity int
    check (Orderquantity > 0)
    );
    
    insert into OrderDetail values
		('O01','P02',50),
        ('O01','P05',50),
        ('O01','P15',10),
        ('O02','P12',20),
		('O02','P13',20),
        ('O02','P10',30),
		('O03','P07',40),
        ('O03','P08',40),
        ('O03','P09',20),
		('O03','P11',10),
        ('O04','P01',100),
        ('O04','P16',200),
        ('O04','P08',300),
        ('O05','P08',200),
        ('O05','P14',150),
        ('O05','P10',150),
        ('O05','P11',200),
        ('O06','P02',500),
        ('O06','P15',100),
        ('O06','P05',100),
        ('O07','P03',50),
        ('O07','P04',50),
        ('O07','P10',100),
        ('O08','P06',50),
        ('O08','P12',150),
        ('O09','P01',100),
        ('O09','P02',100),
        ('O09','P04',100),
        ('O09','P06',100),
        ('O09','P09',200),
        ('O10','P10',300),
        ('O10','P11',300),
        ('O10','P12',300),
        ('O10','P13',300),
        ('O10','P14',300),
        ('O10','P15',300);
select * from OrderDetail;

-- deID,dedate, orderid
create table Delivery 
(
	DeliveryID char (3) primary key,
    DeliveryDate date,
    OrderID char (3),
    foreign key (OrderID) references Orders(OrderID)
);

insert into Delivery values
	('D01','2024-04-22','O01'),
    ('D02','2025-04-23','O02'),
    ('D03','2025-04-22','O03'),
    ('D04','2025-04-22','O04'),
    ('D05','2025-04-22','O05'),
    ('D06','2025-04-24','O06'),
    ('D07','2025-04-23','O07'),
    ('D08','2025-04-24','O08'),
    ('D09','2025-05-01','O09'),
    ('D10','2025-05-01','O10');
select * from Delivery;

-- deid, proid, dequantity.
create table DeliveryDetail
(
DeliveryID char(3),
ProductID char(3),
DeliveryQuantity int,
foreign key (DeliveryID) references Delivery(DeliveryID),
foreign key (ProductID) references Product(ProductID),
primary key (DeliveryID, ProductID)
);

insert into DeliveryDetail values
		('D01','P02',40),
        ('D01','P05',30),
        ('D01','P15',10),
        ('D02','P12',20),
		('D02','P13',20),
        ('D02','P10',30),
		('D03','P07',40),
        ('D03','P08',40),
        ('D03','P09',20),
		('D03','P11',10),
        ('D04','P01',100),
        ('D04','P16',200),
        ('D04','P08',300),
        ('D05','P08',200),
        ('D05','P14',150),
        ('D05','P10',150),
        ('D05','P11',200),
        ('D06','P02',500),
        ('D06','P15',100),
        ('D06','P05',100),
        ('D07','P03',50),
        ('D07','P04',50),
        ('D07','P10',100),
        ('D08','P06',50),
        ('D08','P12',150),
        ('D09','P01',100),
        ('D09','P02',100),
        ('D09','P04',100),
        ('D09','P06',100),
        ('D09','P09',200),
        ('D10','P10',300),
        ('D10','P11',300),
        ('D10','P12',300),
        ('D10','P13',300),
        ('D10','P14',300),
        ('D10','P15',300);
select * from DeliveryDetail;

-- 5.1 All products in category ID ’C02’
select B.*
from Category A, Product B
where A.CategoryID= B.CategoryID
and A.CategoryID = 'C02';

-- 5.2. List of customers who placed orders between d1 and d2. (between day 18/04/2025 - 22/04/2025)

select distinct A.CustomerID, CustomerName, OrderID, OrderDate
from Customer A, Orders B
where A.CustomerID = B.CustomerID 
and  '2025-04-18'< Orderdate < '2025-04-22';

--  5.3. List of customers (ID, name, address) who placed orders in year 2025
select distinct A.CustomerID, A.CustomerName, A.CustomerAddress
from Customer A, Orders B
where A.CustomerID = B.CustomerID
and year(Orderdate) = '2025';

-- 5.4. List of products (ID) ordered in order ID ’O01’.
select B.OrderID, B.ProductID
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID = C.OrderID
and C.OrderID =  'O01';

-- 5.5. List all product for order ’O01’.
select C.OrderID, A.ProductID, A.ProductName, A.Unitprice, A.CategoryID
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID = C.OrderID
and C.OrderID =  'O01';

-- 5.6. List all product (*) for orders on date ’d’. (vd ngày 18/04/2025)
select distinct C.Orderdate, A.ProductID, A.ProductName, A.UnitPrice, A.CategoryID
from Product A, OrderDetail B, Orders C
where A.ProductID=B.ProductID
and B.OrderID=C.OrderID
and Orderdate = '2025-04-18';

-- 5.7. Calculating total quantities for each order (ID).
select OrderID, sum(OrderQuantity) as Quantity
from OrderDetail
group by OrderID;

-- 5.8 Calculating the total quantity for each order (ID) in year 2025.
select '2025',A.OrderID, sum(OrderQuantity) as Quantity
from OrderDetail A, Orders B
where A.OrderID= B.OrderID 
and year(Orderdate) = '2025'
group by A.OrderID;

-- 5.9. Identify orders (ID) with the largest total Cost.
select C.OrderID, sum(UnitPrice) as Cost
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID= C.OrderID
group by C.OrderID
having sum(UnitPrice) >= all 
(
select sum(UnitPrice) as Cost
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID= C.OrderID
group by C.OrderID
);

--  5.10. In 2025, orders (ID) that had the highest total Cost.								
select '2025', C.OrderID, sum(UnitPrice) as Total_Cost
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID = C.OrderID
group by C.OrderID
having sum(UnitPrice) >= all 
(
select sum(UnitPrice) as Total_Cost
from Product A, OrderDetail B, Orders C
where A.ProductID = B.ProductID
and B.OrderID = C.OrderID
group by C.OrderID
);


