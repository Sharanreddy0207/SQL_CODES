create table Departments
(
dep_id int primary key,
dep_name varchar(50) not null unique)


create table Students
(
stu_id int primary key,
name varchar(50) not null,
age int check(age>=17),
dep_id int foreign key references Departments(dep_id))


create table Courses
(
course_id int primary key,
course_name varchar(50) not null,
dep_id int foreign key references Departments(dep_id))

insert into Departments values (1,'ECE'),(2,'CSE'),(3,'MECH'),(4,'EEE'),(5,'CIVIL')
insert into Departments values (6,'ML')

insert into Students values (11,'sharan',23,1),(12,'reddy',17,2),(13,'kishore',19,3),(14,'bharath',30,4),(15,'hemanth',35,5)

insert into Courses values (100,'DBMS',1),(102,'Theremodynamics',2),(103,'Circuits',3),(104,'AI',4),(105,'DS',5)
insert into Courses values (106,'ll',6)
--students age >20
select name,age
from Students
where age>20

--Students who belong to the Electronics dept
select *
from Courses,Departments
where Courses.dep_id=Departments.dep_id
and Departments.dep_name='CSE'


--students details where department="ECE"
select Students.*,Departments.dep_name 
from Students,Departments
where Students.dep_id=departments.dep_id and Departments.dep_name='ECE'

--inner join
select s.name,d.dep_name
from Students s
inner join Departments d on s.dep_id=d.dep_id

--left join
select c.course_name,d.*
from Courses c
left join Departments d on c.dep_id=d.dep_id


--right join
select s.name,s.dep_id,c.course_name
from Students s
right join Courses c on s.dep_id=c.dep_id


