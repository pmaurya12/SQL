create database sample
use sample
create table data (id int)
insert into data values (1)
select * from data

update
[dbo].[data]
set id =100 where id=1

alter database sample1 modify name =sample
alter table [dbo].[data]
add p_id int identity(1,5)

alter table [dbo].[data]
alter column p_name varchar(12)


