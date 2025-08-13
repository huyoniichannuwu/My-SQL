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
ClassName varchar(30),
ClassYear int
);

insert into class 
values
		('C01','Computer Science','2024'),
        ('C02','Computer Architecture','2024'),
        ('C03','Data Science','2024');
	

select * from class;

create table student
(
StudentID char(3) primary key,
StudentName varchar(20),
StudentAddress varchar(20),
ClassID char(3)
);
select * from student;

create table studentgrades
(
	StudentID CHAR(3),
    SubjectID CHAR(3),
    Grades FLOAT,
    PRIMARY KEY (StudentID, SubjectID)
);
-- chỉ có 10 sv có điểm
-- mỗi sv có điểm so le nhau, có đậu có rớt table
insert into studentgrades
values	
	('T01', 'S01', 7),
    ('T01','S03', 4),
-- Trên là sv 'T01' có thi 2 môn và 1 môn rớt
	('T02','S02',8),
    ('T02','S01',7);
-- Trên là sv 'T02' có thi 2 môn và 2 môn đều đạt

select * from studentgrades;

-- find the students that belong to ClassID "C02"
select *
from student
where ClassID = 'C02';
    




