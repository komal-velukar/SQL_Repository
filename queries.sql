use companies;

 create table hcltech(
 dept_id int primary key,
 dept_name varchar(240),
 emp_name varchar(245),
 salary bigint default  30000,
 city varchar(233)default 'nagpur');
 
insert into  hcltech  (dept_id,dept_name, emp_name , city)values (101,'HR','sharukh','goa');
insert into  hcltech  (dept_id,dept_name, emp_name , salary)values (102,'HR','salman',40000);
insert into  hcltech  (dept_id,dept_name, emp_name , salary)values (103,'SALES','akshy',50000);
insert into hcltech values(104,'SALES','ajay',55000,'bombay');
insert into hcltech values(105,'QA','ranveer',33000,'Amritsar');
insert into hcltech values(106,'QA','ranbir',80000,'bombay');
insert into hcltech values(107,'DEV','sidheart',44000,'Noida');
insert into hcltech (dept_id,dept_name, emp_name , city)values(108,'DEV','shahid','Noida');
insert into hcltech (dept_id,dept_name, emp_name , city)values(109,'TEST','varun','Noida');
insert into hcltech values(110,'TEST','vijay',25000,'chennai');

 
 
  select * from hcltech where emp_name ='sidheart';
  select * from hcltech where city = 'nagpur' or dept_name ='TEST';
  select * from hcltech where emp_name in('salman','sharukh');
  select * from hcltech where city in('bombay','amritsar');
  select * from hcltech where dept_id between 104 and 105;
  select * from hcltech where dept_id = 109;
  select * from hcltech where salary between 30000 and 80000;
  select * from hcltech where salary between 50000 and 80000;
  select city ,count(salary) from hcltech group by city;
  select city ,avg(emp_name) from hcltech group by city;
  select city ,avg(salary) from hcltech group by city;
  select emp_name ,avg(salary) from hcltech group by emp_name;
  select emp_name ,dept_id,avg(salary) from hcltech order by dept_id desc;
  select * from hcltech order by dept_id desc;
  select * from hcltech where city ='nagpur' limit 2;
  select dept_id,dept_name from hcltech;
  select emp_name,city from hcltech;
  select salary ,dept_id from hcltech;
  select city,emp_name from hcltech limit 3;
  select max(salary) from hcltech limit 3;
  select min(salary) from hcltech limit 2;
  select * from hcltech where salary between 30000 and 80000 limit 5;
  select * from hcltech where salary between 30000 and 80000;
  select distinct city from hcltech ;
  select distinct salary from hcltech;
  select distinct salary from hcltech order by salary desc limit 4 offset 3;
  select distinct salary from hcltech order by salary asc limit 3 offset 0;
  select distinct salary from hcltech order by salary asc limit 8 offset 2;
  
  alter table hcltech change salary payment int;
  
  alter table hcltech change city location varchar(250);
  
  alter table hcltech add column age int;
  
  delete from hcltech where emp_name ='vijay';
  
  alter table hcltech drop column age;
  alter table hcltech drop row 110;
  alter table hcltech add column age int not null default 25;
  select * from hcltech;
  