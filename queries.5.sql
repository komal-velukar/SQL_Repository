use college;

create table broker(id int 
,name varchar(250));

insert into broker values
(101,'adam'),
(102,'kush'),
(103,'reva');

select * from broker;



create table owner(id int ,
name varchar(149));

insert into owner values(102,'ken'),
(103,'shiv'),(104,'amar'),(105,'ajit');

select * from owner;

select * from broker 
inner join owner on
broker.id=owner.id;

select * from broker 
left join owner on
broker.id=owner.id
union
select * from broker 
right join owner on
broker.id=owner.id;

select * from broker as b 
left join owner as o
 on b.id=o.id
 where o.id is null;

select * from broker as b  
right join owner as o on
b.id=o.id where
b.id is null;

create table shop(id int primary key,
item_name varchar(250),item_id int);

insert into shop values
(101,'chilli powder',103),
(102,'salt',null),(103,'turmeric',102),
(104,'sinmon',101);

drop table shop;

select * from shop as s
join shop as t on
s.id = t.item_id;

select  s.item_name as item_name ,t.item_name
from shop as s
join shop as t on
s.id = t.item_id;

select item_name from shop
union
select item_name from shop;

select item_name from shop
union all
select item_name from shop;

select * from shop;


