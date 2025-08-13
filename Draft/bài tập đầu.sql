create database qlsv_D;
use qlsv_d;

create table subject
(
	 SubjectID char(3) primary key, 
     SubjectName varchar(20), 
     Units int
); 

insert into subject
values
	('S01', 'Toan', 5),
    ('S02', 'Ly', 2),
    ('S03','Hoa', 2),
    ('S04','Van', 3),
    ('S05','Anh', 4);

select * from subject;

create table class
(
 ClassID char(3) primary key, 
ClassName varchar(20), 
ClassYear int
);

insert into class values
	('C01', 'Computer Science', '2023'),
    ('C02', 'Computer Achitecture', '2024'),
    ('C03','Data Science', '2023');
    
    select * from class subject
    
    

    