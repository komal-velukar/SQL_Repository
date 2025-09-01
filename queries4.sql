use college;

create table student(
student_id int,
name varchar(255));

insert into student values (101 ,'adam'),
(102 ,'ken'),
(103,'zain');

create table course(
id int ,
course varchar(250));

drop table course;
insert into  course values (id ,course),
(102,'english'),
(103,'math'),
(105,'science'),
(107,'comp sciince');

select * from student 
inner join course 
on student.student_id = course.id; 

// innere join

select * from student as s
inner join course as c
on s.student_id = c.id; 

//full join

select * from student as s
left join course as c
on s.student_id = c.id 

union
select * from student as s
right join course as c
on s.student_id = c.id; 

// xclusive left join

select * from student as s
left join course as c
on s.student_id = c.id 
where c.id is null;

// xclusive right join

select * from student as s
right join course as c
on s.student_id = c.id 
where s.student_id is null;


create table employee(id int primary key ,
name varchar(50),
manager_id int );

insert into employee (id ,name , manager_id) values(101,'adam',103),
(102,'bob',104),
(103,'casey',null),
(104,'donald',103);

drop table employee;
select * from employee;

//self joinn

select * from employee as a
join employee as b
on a.id = b.manager_id;

select a.name as manager_name , b.name 
from employee as a
join employee as b
on a.id = b.manager_id;

//union retrns unique value 
select name from employee
union
select name from employee;

//union all return evrything with duplicates also
 
select name from employee
union all
select name from employee;

