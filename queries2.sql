create database if not exists school;
use school;

create table scorecard(
roll_no int primary key,

name varchar(250),
maths int ,
eng int default 35,
sci int default 67,
hindi int ,
status varchar(255));



insert into scorecard values(101,'VED',55,88,78,44,'PASS');
insert into scorecard (roll_no,name,maths,hindi,status)values(102,'TEJ',55,47,'PASS');
insert into scorecard(roll_no,name,maths,hindi,status) values(103,'AMAR',34,45,'FAIL');
insert into scorecard values(104,'ARYA',55,88,78,45,'PASS');
insert into scorecard(roll_no,name,maths,hindi,status) values(105,'SIYA',32,78,'FAIL');
insert into scorecard values(106,'OVI',55,82,78,94,'PASS');
insert into scorecard values(107,'OM',53,81,76,93,'PASS');
insert into scorecard (roll_no,name,maths,hindi,status)values(108,'RAM',18,42,'FAIL');
insert into scorecard values(109,'SHIV',66,80,70,45,'PASS');
insert into scorecard values(110,'TOM',56,88,99,45,'PASS');

select roll_no, min(maths) as min_marks from scorecard group by roll_no limit 2 offset 3;
select roll_no,max(sci) as max_marks from scorecard group by roll_no limit 2 offset 4;
select status ,name from scorecard limit 2 offset 1;
select name,status from scorecard where status ='FAIL' group by name limit 3 offset 0;
select max(eng) from scorecard;
select min(sci) from scorecard;
select min(sci) as low_marks from scorecard;
select status as designtion from scorecard;
select name from scorecard limit 5 offset 3;
delete from scorecard where name='tej';
select * from scorecard where roll_no between 101 and 106;
select distinct status from scorecard;
alter table scorecard drop column total_marks;
alter table scorecard add column grade varchar(255) default'A%';
alter table scorecard add column totall_marks int default 300;
alter table scorecard add column percentage int ;
delete from scorecard where roll_no=110;
alter table scorecard change sci science varchar(250);
alter table scorecard change eng english varchar(250);
select english ,science from scorecard;
select * from scorecard where name ='ovi' or english =99;
select * from scorecard where roll_no =101 and name='ved';
select maths from scorecard order by maths desc;
select maths from scorecard order by maths asc;
select name ,count(maths) from scorecard group by name;
select name ,max(maths) from scorecard group by name;
select name ,avg(maths) from scorecard group by name;
select name ,sum(maths) from scorecard group by name;
select * from scorecard where name in ('shiv','arya');
select * from scorecard where maths in (53,56);

update scorecard 
set name ='komal'
where roll_no =101;

update scorecard
set english = english + 50;

update scorecard
set english = english - 5;

update scorecard
set english = english /5;

update scorecard
set english = english %5;

update scorecard
set english = english * 5;


update scorecard 
set percentage =(maths+english+science)* 100.0/ totall_marks ;

select roll_no,name,percentage
from scorecard order by percentage desc limit 1;

select roll_no,name,percentage
from scorecard order by percentage asc limit 1;

select roll_no,name,percentage
from scorecard order by percentage desc limit 3;

select roll_no , name ,percentage
from scorecard where percentage = (select max(percentage) from scorecard);

select roll_no , name ,percentage
from scorecard where percentage = (select min(percentage) from scorecard);



select * from scorecard;

