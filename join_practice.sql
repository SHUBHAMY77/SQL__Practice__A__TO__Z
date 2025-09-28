drop table if exists table_1;
create table table_1
(id varchar);

drop table if exists table_2;
create table table_2
(id varchar);

insert into table_1 values ('1'),(''),(''),('2'),(null),('3'),('3');
insert into table_2 values ('1'),('1'),(''),('2'),('4'),(null);

select * from table_1;
select * from table_2;

select count(1)
from table_1 t1
join table_2 t2 on t1.id = t2.id;


select count(1)
from table_1 t1
left join table_2 t2 on t1.id = t2.id;

select count(1)
from table_1 t1
right join table_2 t2 on t1.id = t2.id;

select count(1)
from table_1 t1
full join table_2 t2 on t1.id = t2.id;

select count(1)
from table_1 t1
cross join table_2 t2;


----- Scenario 3 -----

drop table if exists table_1;
create table table_1
(id varchar(10));

drop table if exists table_2;
create table table_2
(id varchar(10));

drop table if exists table_3;
create table table_3
(id varchar(10));

insert into table_1 values ('y'),('x'),('x'),('0'),('z'),(null),('1');
insert into table_2 values ('x'),('0'),('y'),('0'),('z'),(null);
insert into table_3 values ('z'),('z'),('z'),('x'),('x'),(null),('1');

select * from table_1;
select * from table_2;
select * from table_3;

Questions.
select count(1)
from table_1 t1
join table_2 t2 on t1.id = t2.id
join table_3 t3 on t3.id = t2.id; --7

select count(1)
from table_1 t1
left join table_2 t2 on t1.id = t2.id
left join table_3 t3 on t3.id = t2.id;--12

select count(*)
from table_1 t1
left join table_2 t2 on t1.id = t2.id
join table_3 t3 on t3.id = t2.id;--7


select count(1)
from table_1 t1
right join table_2 t2 on t1.id = t2.id
right join table_3 t3 on t3.id = t2.id;--9

select count(1)
from table_1 t1
right join table_2 t2 on t1.id = t2.id
inner join table_3 t3 on t3.id = t2.id;

select *
from table_1 t1
full join table_2 t2 on t1.id = t2.id
full join table_3 t3 on t3.id = t2.id;

select count(1)
from table_1 t1
cross join table_2 t2
cross join table_3 t3;
