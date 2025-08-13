create database db03;
use db03;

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
CategoryID char(3)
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
select * from product;

-- bang warehouse
create table Warehouse
(
WarehouseID	CHAR(3),
WarehouseAddress varchar(30),
CategoryID char(3)
);
insert into Warehouse values
	('W01','Da Lat City','C01'),
    ('W02','Vung Tau City','C02'),
    ('W03','Ho Chi Minh City','C03'),
    ('W04','Ha Noi City','C03');
select * from Warehouse;

-- bang instock
create TABLE Instock
(
WarehouseID char(3),
ProductID char(3),
Quantity int,
primary key(WarehouseID,ProductID)
);

insert into Instock values
	('W01','P01',100),
    ('W01','P02',50),
    ('W01','P03',100),
    ('W01','P04',100),
    ('W01','P05',70),
    ('W01','P06',70),
    
    ('W02','P07',300),
    ('W02','P08',300),
    ('W02','P09',100),
    ('W02','P10',300),
    ('W02','P11',100),
    
    ('W03','P12',200),
    ('W03','P13',200),
    ('W03','P14',50),
    ('W03','P15',50),
    ('W03','P16',400),
    
    ('W04','P12',200),
    ('W04','P13',200),
    ('W04','P14',500),
    ('W04','P15',200),
    ('W04','P16',100);
    
    
    -- 5.1. Find the the products that belong to category ID ”C02”.
    select *
    from Product
    where categoryID = 'C02';
    
    --  5.2. Find the warehouses (*) that store category ID ”C01”.
    select *
    from warehouse
    where categoryID = 'C01';
    
    --  5.3. List the warehouses (*) storing products with the name ’bo’.
    select A.*
    from warehouse A, instock B, product C
	where A.WarehouseID = B.WarehouseID
    and B.ProductID = C.ProductID
    and ProductName = 'bo';
    
    --  5.4. List all the products which can be stored in warehouse ID ’W01’.
    select  WarehouseID,A.*
    from product A, warehouse B
    where A.CategoryID= B.CategoryID
    and WarehouseID = 'W01';
    
    -- 5.5.Calculate the total quantity for each warehouse.
    select A.WarehouseID, sum(B.quantity) as Quantity
    from warehouse A, Instock B
    where A.WarehouseID = B.warehouseID
    group by warehouseID;
    
    -- 5.6. Find the warehouse which has the largest total quantity.
    select A.WarehouseID, sum(quantity) as Quantity
    from warehouse A, instock B
    where A.WarehouseID= B.WarehouseID
    group by A.warehouseID
    having sum(quantity) >= all
    (
    select sum(quantity) as Quantity
    from warehouse A, instock B
    where A.WarehouseID = B.WarehouseID
    group by A.WarehouseID
    );
    
    -- 5.7. Computing the number of products in each warehouse.
    select A.WarehouseID, count(B.ProductID) as Number_of_products
    from warehouse A, product B
    where A.CategoryID = B.CategoryID
    group by A.WarehouseID;   -- hỏi thầy sao W4 lên trước W3 
    
    -- 5.8. Find the warehouses that have the largest number of products.
    select A.WarehouseID, count(B.ProductID) as Number_of_products
    from warehouse A, Product B
    where A.CategoryID = B.CategoryID
    group by A.WarehouseID
    having count(B.ProductID) >= all 
    (
	select count(B.ProductID) as Number_of_products
    from warehouse A, Product B
    where A.CategoryID = B.CategoryID
    group by A.WarehouseID
    );
    
    -- 5.9. Calculating the total quantity for each product.
    select B.ProductID, B.ProductName , sum(A.Quantity) as Quantity
    from instock A, product B
    where A.ProductID = B.ProductID
    group by B.ProductID;
    
    -- 5.10. Show the products with the largest total quantity.
    select  A.ProductID, A.ProductName, sum(B.quantity) as Quantity
    from product A, instock B
    where A.productID=B.productID
    group by A.ProductID
    having sum(B.Quantity) >= all
    (
    select sum(B.Quantity) as Quantity
    from product A, instock B
    where A.ProductID = B.ProductID
    group by A.ProductID
    );
    
    -- câu ngoài 1. ktra hàng ko thuộc loại hàng
    select *
    from product
    where CategoryID not in ( select CategoryID from category ) ;
    
    -- 2. kho hàng  cho phép chức loại( chưa có )
    select * 
    from warehouse
    where CategoryID not in ( select CategoryID from category );
    
    -- 3. ktra hàng lộn kho
    select *
    from Instock X
    where ProductID NOT IN ( select ProductID
							 from warehouse A, product B
                             where X.WarehouseID = A.WarehouseID
                             and A.CategoryID = B.CategoryID );
    
    