use companies;

create table  if not exists employees(
emp_id int primary key ,
name varchar(50),
dept varchar(50),
base_salary decimal(10,2),
increment decimal(10,2),
total_salary decimal(10,2)

);

insert into employees(emp_id,name,dept,base_salary,increment)values(1,'komal','IT',50000.00,4000.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(2,'tej','HR',44000.00,3000.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(3,'ovi','IT',60000.00,1000.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(4,'ben','SALSE',56000.00,400.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(5,'tom','HR',55000.00,5000.00);
insert into employees (emp_id,name,dept,base_salary,increment)values(6,'shiv','SALSE',70000.00,2000.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(7,'keshv','IT',80000.00,500.00);
insert into employees(emp_id,name,dept,base_salary,increment)values(8,'reva','IT',77000.00,2000.00);
insert into employees(emp_id,name,dept,base_salary,increment) values(9,'ajit','HR',60000.00,500.00);

update employees 
set total_salary = base_salary + increment ;

update employees set increment = increment + 2000
where dept ='HR';

select emp_id, name , dept , total_salary 
from employees order by total_salary desc limit 1;

select emp_id, name , dept , total_salary 
from employees order by total_salary asc limit 1;

update employees set base_salary=base_salary * 1.10;

update employees set base_salary=base_salary * 1.5;

update employees set increment = increment -5000;

select emp_id, name , dept , base_salary,increment,total_salary 
from employees ;

select* from employees;