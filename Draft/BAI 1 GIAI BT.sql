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
        ('C03','Data Science','2023');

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
    Grades float
);
-- chỉ có 10 sv có điểm
-- mỗi sv có điểm so le nhau, có đậu có rớt table
insert into studentgrades
values	
	('T01', 'S01', '7'),
    ('T01','S03', '3'),
-- Trên là sv 'T01' có thi 2 môn và 1 môn rớt
	('T02','S02','8'),
    ('T02','S01','7'),
    ('T02','S03','3'),
-- Trên là sv 'T02' có thi 3 môn và 2 môn đạt, 1 môn rớt
	('T03','S01','6'),
	('T03','S02','6'),
    ('T03','S03','6'),
    ('T03','S04',null),
	('T03','S05',null),
-- Trên là sv 'T03' có thi 3 môn và 3 môn đều đạt
	('T04','S02','8'),
    ('T04','S03','9'),
    ('T04','S04','8'),
    ('T05','S04','8'),
	('T05','S05','10'),
    ('T06','S01','10'),
    ('T06','S02','8'),
    ('T07','S03','9'),
    ('T07','S04','9'),
    ('T08','S01','6'),
    ('T08','S02','9'),
    ('T09','S01','8'),
    ('T09','S05','10'),
    ('T10','S02','6.5'),
    ('T10','S04','9.5'),
    ('T11','S01','6.5'),
    ('T11','S02','6.5'),
    ('T12','S03','6.5'),
    ('T13','S02','7'),
    ('T13','S03','7'),
    ('T13','S04','7'),
    ('T14','S01','10'),
    ('T14','S02','10'),
    ('T15','S05','3'),
    ('T15','S04','5.5'),
    ('T16','S02','8'),
    ('T16','S03','8'),
    ('T17','S01','6.5'),
    ('T17','S02','6.5'),
    ('T18','S03','7.8'),
    ('T18','S04','6.5'),
    ('T19','S01','1'),
    ('T19','S02','6'),
    ('T20','S01','9'),
    ('T20','S02','9.5'),
    ('T20','S03','10');
select * from studentgrades;

-- 5.1 find the students that belong to ClassID "C02"
select *
from student
where ClassID = 'C02';

-- 5.2 Find the students that belong to class name = ”Computer Science”
select *
from student A, class B
where A.ClassID = B.ClassID
	and ClassName = 'Computer Science';

-- 5.3. Find the students (All information) whose class year is ”2023”
select StudentID, StudentName , A.ClassID, ClassName, ClassYear
from student A, class B
where A.ClassID=B.ClassID
	and ClassYEar = '2023';
    
-- 5.4.Find the Subject (name and units) of the Subject ID “S01”.
select *
from subject
where subjectID = 'S01';

-- 5.5.What are the grades of student ”T02” for subject ”S02”?
select *
from studentgrades
where subjectID = 'S02';

-- 5.6.Find the subjects (ID, Name, and Grades) in which student ”T02” failed
select A.SubjectID, SubjectName, Grades
from studentgrades A, Subject B
where A.SubjectID=B.SubjectID
and Grades < '4'
and studentID = 'T02';

-- 5.7 Which subjects (*) did student ”T03” never take the exam for?
select StudentID, A.SubjectID, Grades, B.SubjectName
from studentgrades A, subject B
where studentID ='T03'
and A.SubjectID=B.SubjectID
and grades is null;
-- 5.8. How many students are in each class?
select ClassID, count(*) 
from student
group by ClassID;

-- 5.9. Find the classes with the largest number of students.
select ClassID, count(*) as ss  -- ss => si so
from student
group by ClassID
Having count(*) >= all 
(
 select count(*) 
 from student group by ClassID
 );

-- 5.10. Calculate the GPA (grade point average) of student ID ”T02”. (dùng Avg	)
select avg(grades) as GPA
from studentgrades
where StudentID = 'T02';

-- 5.11. Calculate the GPA for each student.
select studentID, avg(grades) as GPA
from studentgrades
group by StudentID;
-- 12,13,14,15

-- 5.12. Calculate the GPA of class ID ”C02”.
select avg(grades) as GPA
from studentgrades A, student B
where B.ClassID = 'C02';

-- 5.13. Calculate the GPA for each class.
select ClassID, avg(grades) as GPA
from studentgrades A, student B
where A.StudentID=B.StudentID
group by ClassID;

-- 5.14.Find the students who have the largest GPA.
select StudentID, avg(grades) as GPA
from studentgrades
group by StudentID
having avg(grades)  >= all
(
select avg(grades) as GPA 
from studentgrades 
group by StudentID
);

-- cách 2:
select StudentID, avg(grades) as GPA
from studentgrades
group by studentID
having avg(grades) >= all
(
select max(gpa)
from(select avg(grades) as GPA from studentgrades group by studentID)
as subquery
);

-- 5.15. Find the students (ID and Name) who have the largest GPA.
select A.StudentID, B.StudentName, avg(grades) as GPA
From studentgrades A, student B
where A.StudentID=B.StudentID
group by A.StudentID, B.studentname
having avg(grades) >= all
(
select avg(grades) as GPA
from studentgrades A, student B
where A.StudentID=B.StudentID
group by A.studentID, B.studentname  -- phải thêm student , hệ khác có khi 0 chấp nhận
);

