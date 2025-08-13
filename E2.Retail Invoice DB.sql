create database DB02;
use db02;

create table Category	
(
CategoryID CHAR(3) PRIMARY KEY,
CategoryName varchar(20)
);

insert into Category
values
	('C01','VEGETABLES'),
    ('C02','MEATS'),
    ('C03','FLAVORING'),
    ('C04','MEDICINE'),
    ('C05','DRINKS');
    
select * from Category;

create table Product
(
ProductID char(3) primary key,
ProductName varchar(20),
UnitPrice float,
CategoryID char(3)
);

insert into Product
values
-- unit price: tính đơn giá/kg
	('P01','RAU MUONG','10000','C01'),
    ('P02','CAI THIA','13000','C01'),
    ('P03','MONG TOI','17000','C01'),
    ('P04','BONG CAI','9000','C01'),
    ('P05','CAI NGOT','10000','C01'),
    ('P06','RAU DIEP','8500','C01'),
	('P07','RAU LAN','7500','C01'),
    ('P08','THIT BO','20000','C02'),
    ('P09','THIT GA','25000','C02'),
    ('P10','THIT LON','20000','C02'),
    ('P11','THIT CA NGU','23000','C02'),
    ('P12','THIT BACH TUOC','30000','C02'),
    ('P13','THIT DE','30000','C02'),
    ('P14','TUONG OT CHINSU','10000','C03'),
    ('P15','TUONG CA CHINSU','10000','C03'),
    ('P16','NUOC TUONG MAGGIE','10000','C03'),
    ('P17','SA TE TOM HAO HAO','20000','C03'),
    ('P18','PARACETAMOL','45000','C04'),
    ('P19','SIRO HO ICH NHI','40000','C04'),
    ('P20','VITAMIN C','30000','C04'),
    ('P21','VITAMIN D','30000','C04'),
    ('P22','COCA COLA','10000','C05'),
    ('P23','PEPSI','10000','C05'),
    ('P24','SPRITE','10000','C05'),
    ('P25','7 UP','10000','C05'),
    ('P26','FANTA CAM','10000','C05'),
    ('P27','FANTA SO DA KEM','10000','C05'),
    ('P28','DR.THANH','12000','C05'),
    ('P29','NUOC EP NHO','15000','C05'),
    ('P30','NUOC EP CAM','15000','C05');

select * from Product

create table Invoice
(
InvoiceID char(3) primary key,
InvoiceDate date,
Description varchar(30)
);
insert into Invoice
values
	('I01','2023-02-01','RAU TUOI DAU TUAN'),
    ('I02','2023-02-01','THIT BO NHAP KHAU'),
    ('I03','2023-02-01','THIT GA VA LON TRANG TRAI'),
    ('I04','2025-02-03','HAI SAN XUAT KHAU'),
    ('I05','2024-02-01','THIT DE TUOI'),
    ('I06','2024-02-02','GIA VI CHINSU'),
	('I07','2024-02-02','SA TE TOM NHAP KHAU'),
    ('I08','2025-02-02','THUOC MEN TRI CUM'),
    ('I09','2025-02-02','NUOC NGOT CO GA'),
    ('I10','2025-02-03','NUOC EP HOA QUA');

SELECT * FROM Invoice

create table InvoiceDetail
(
InvoiceID char(3),
ProductID char (3),
Quantity decimal(4, 2),
primary key (InvoiceID, ProductID)
);

insert into InvoiceDetail
values
-- quantity tính theo kí lo gram(KG)
	('I01','P01','0.5'),
    ('I01','P02','1'),
    ('I01','P03','1'),
    ('I01','P04','1.5'),
    ('I01','P05','0.5'),
    ('I01','P06','2'),
    ('I01','P07','1'),
    ('I02','P08','20'),
    ('I03','P09','18.5'),
    ('I03','P10','18.5'),
    ('I04','P11','20'),
    ('I04','P12','10'),
    ('I05','P13','15'),

-- khoi luong 1 chai tuong ot chinsu = 1kg 
    ('I06','P14','1'),
-- khoi luong 1 chai tuong ca chinsu = 1kg    
    ('I06','P15','1'),
    
    ('I07','P16','0.75'),
    ('I07','P17','1.5'),
    ('I08','P18','0.5'),
    ('I08','P19','0.5'),
-- 4 vien vitamin C, 1 vien/250g   
   ('I08','P20','1'),
-- 4 vien vitamin D, 1 vien/250g
	('I08','P21','1'),
-- nuoc ngot co ga, 1 loc' 4 chai (1 chai/500ml)    
    ('I09','P22','2'),
    ('I09','P23','2'),
    ('I09','P24','2'),
    ('I09','P25','2'),
    ('I09','P26','2'),
    ('I09','P27','2'),
    ('I09','P28','2'),
-- 2 binh nuoc ep (1 binh/500ml)    
    ('I10','P29','1'),
    ('I10','P30','1');
    
select * from InvoiceDetail;

-- 5.1
select ProductName, categoryID
from product
where categoryID = 'C01';

-- 5.2
select *
from product 
where categoryID = 'C02';

-- 5.3 Find the products (*) with a unit price between 10 and 50.
select *
from product
where UnitPrice between 10000 and 50000;

--  5.4. Which invoices were created on date d?
select *
from invoice
where invoicedate = 'd';
