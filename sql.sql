create database  alien_3;
use alien_3;
create table alien_3(id INT PRIMARY KEY,name VARCHAR(20),dept VARCHAR(20));
insert into alien_3 values(12,"Ram",'IT'),(13,"Sita",'IT');
select *from alien_3;
create database  alien;
use alien_5;
create table alien_5(id INT,name VARCHAR(20),dept VARCHAR(20) PRIMARY KEY,foreign key(id) references alien_3.alien_3(id));
insert into alien_5 values(12,"Ram",'IT'),(12,"Sita",'IT');
select *from alien_5;
select *from alien_3.alien_3;
select distinct dept from alien_5;
create table alps(id int ,name VARCHAR(20),dept VARCHAR(20));
insert into alps values (1,"Ramya",'ECE'),(2,"Ron",'IT');
select *from alps; 
select *from alps WHERE dept='IT'; 
delete from alps WHERE id=2; 
select name,dept from alps ORDER BY id;
select id,count(*) from alps group by id;
select id,count(*) from alps group by id having count(*)>1;
select *from alps where id=2;
select *from alps limit 2;




 






