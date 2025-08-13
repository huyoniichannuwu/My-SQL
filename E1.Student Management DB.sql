use qlsv_d;

create table subject
(
	 SubjectID char(3) primary key, 
     SubjectName varchar(20) not null,
     Units int,
     check(Units > 0)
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
StudentAddress varchar(40),
ClassID char(3),
foreign key (ClassID) references class(ClassID)
);

-- Chèn dữ liệu cho 20 học sinh
INSERT INTO student (StudentID, StudentName, StudentAddress, ClassID) VALUES
('T01', 'Nguyễn Văn A', 'Số 1, Đường ABC, TP.HCM', 'C01'),
('T02', 'Trần Thị B', 'Số 2, Đường DEF, Hà Nội', 'C02'),
('T03', 'Lê Văn C', 'Số 3, Đường GHI, Đà Nẵng', 'C01'),
('T04', 'Phạm Thị D', 'Số 4, Đường JKL, Cần Thơ', 'C02'),
('T05', 'Vương Tuấn E', 'Số 5, Đường MNO, Hải Phòng', 'C03'),
('T06', 'Hoàng Anh F', 'Số 6, Đường PQR, Nha Trang', 'C03'),
('T07', 'Nguyễn Thị G', 'Số 7, Đường STU, Vũng Tàu', 'C01'),
('T08', 'Trịnh Minh H', 'Số 8, Đường VWX, Huế', 'C01'),
('T09', 'Lý Quốc I', 'Số 9, Đường YZ, Quảng Ninh', 'C02'),
('T10', 'Đỗ Thị J', 'Số 10, Đường ZA, Bình Dương', 'C03'),
('T11', 'Nguyễn Đăng K', 'Số 11, Đường BC, Đồng Nai', 'C02'),
('T12', 'Trần Quỳnh L', 'Số 12, Đường DE, Bà Rịa - Vũng Tàu', 'C02'),
('T13', 'Lê Bảo M', 'Số 13, Đường FG, An Giang', 'C01'),
('T14', 'Phạm Đức N', 'Số 14, Đường HI, Kiên Giang', 'C01'),
('T15', 'Vương Ngọc O', 'Số 15, Đường JK, Cần Thơ', 'C01'),
('T16', 'Hoàng Linh P', 'Số 16, Đường LM, Đồng Tháp', 'C03'),
('T17', 'Nguyễn Mai Q', 'Số 17, Đường NO, Tiền Giang', 'C03'),
('T18', 'Trịnh Thu R', 'Số 18, Đường PQ, Vĩnh Long', 'C01'),
('T19', 'Lý Thành S', 'Số 19, Đường RS, Bến Tre', 'C03'),
('T20', 'Đỗ Phương T', 'Số 20, Đường TU, Trà Vinh', 'C02');
select * from student;

create table studentgrades
(
	StudentID CHAR(3),
    SubjectID CHAR(3),
    Grades float,
    primary key (StudentID, SubjectID),
    foreign key (StudentID) references student(StudentID),
    foreign key (SubjectID) references subject(SubjectID)
);
-- chỉ có 10 sv có điểm
-- mỗi sv có điểm so le nhau, có đậu có rớt table
insert into studentgrades
values	
	('T01', 'S01', 7),
    ('T01','S03', 3),
    ('T01','S02',4),
    ('T01','S04',7),
    ('T01','S05',9),
-- Trên là sv 'T01' có thi 2 môn và 1 môn rớt
	('T02','S02',8),
    ('T02','S01',7),
    ('T02','S03',8),
    ('T02','S04',8),
    ('T02','S05',8),
-- Trên là sv 'T02' có thi 5 môn và tất cả môn đạt
	('T03','S01',6),
	('T03','S02',6),
    ('T03','S03',6),
    ('T03','S04',null),
	('T03','S05',null),
-- Trên là sv 'T03' có thi 3 môn và 3 môn đều đạt
	('T04','S02',8),
    ('T04','S03',9),
    ('T04','S04',8),
    ('T05','S04',8),
	('T05','S05',10),
    ('T06','S01',10),
    ('T06','S02',8),
    ('T07','S03',9),
    ('T07','S04',9),
    ('T08','S01',6),
    ('T08','S02',9),
    ('T09','S01',8),
    ('T09','S05',10),
    ('T10','S02',6.5),
    ('T10','S04',9.5),
    ('T11','S01',6.5),
    ('T11','S02',6.5),
    ('T12','S03',6.5),
    ('T13','S02',7),
    ('T13','S03',7),
    ('T13','S04',7),
    ('T14','S01',10),
    ('T14','S02',10),
    ('T15','S05',3),
    ('T15','S04',5.5),
    ('T16','S02',8),
    ('T16','S03',8),
    ('T17','S01',6.5),
    ('T17','S02',6.5),
    ('T18','S03',7.8),
    ('T18','S04',6.5),
    ('T19','S01',1),
    ('T19','S02',6),
    ('T20','S01',9),
    ('T20','S02',9.5),
    ('T20','S03',10);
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

-- 5.16.Find the classes that have the largest average GPA.
select ClassID, avg(grades) as GPA
from studentgrades A, student B
where A.studentID=B.studentID
group by classID
having avg(grades) >= all
(
select avg(grades) as GPA
from studentgrades A, student B
where A.studentID=B.studentID
group by classID
);
-- tìm GPA of each class
select ClassID, avg(grades) as GPA
from studentgrades A, student B
where A.studentID=B.studentID
group by ClassID;

--  5.17. Find the classes (ID and Name) that have the largest average GPA.
select C.ClassID, C.ClassName, avg(grades) as GPA
from studentgrades A, student B, class C
WHERE A.studentID = B.studentID
and B.ClassID = C.ClassID
group by C.ClassID, C.ClassName
having avg(grades) >= all
(
select avg(grades) as GPA
from studentgrades A, student B, class C
WHERE A.studentID = B.studentID
and B.ClassID = C.ClassID
group by C.ClassID, C.ClassName
);

-- 5.18. Calculate the GPA with weights for each student.
select StudentID, sum(grades+units)/sum(units)
from studentgrades A, Subject B
where A.SubjectID = B.SubjectID
group by StudentID;

-- 5.19 Weighted GPA calculation for each student (ID and namE)
select A.StudentID,C.StudentName, sum(grades+units)/sum(units)
from studentgrades A, subject B, student c
where A.subjectID = B.subjectID
and A.studentID = C.studentID
group by A.StudentID,C.studentName;

--  5.20. Which students have received a grade in all subjects?
-- studentgrades(studentid, subjectid) / subject ( subject id)
select distinct studentID
from studentgrades A 
where Not Exists (
select *
from subject
where subjectID not in (
select subjectID
From studentgrades B
Where A.studentID = B.studentID
)
);

-- 5.21. Which students have received a grade in...
-- all subjects where each subject has 2 units?
-- studentgrades(studentid, subjectid) / subject ( subject id)
select distinct A.studentID
from studentgrades A
where not exists 
(
select *
from subject B
where units = 2
and subjectID not in 
(select subjectID
From studentgrades 
where studentID= A.studentID
)
);

-- 5.22. Which students have passed (grade >= 5) in 
-- all subjects where each subject has 2 units?
-- studentgrades(studentid, subjectid) / subject ( subject id)
select distinct A.studentID
from studentgrades A
where grades >= 5
and Not exists 
(
select *
from subject B
where subjectID not in
(
select subjectID
from studentgrades
where StudentID= A.StudentID
)
);

-- khóa ngoại: TRONG TẬP


