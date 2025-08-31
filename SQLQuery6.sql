create schema secure_audit authorization dbo

create table emp_audit (sid_emp int not null)

grant select on schema :: secure_audit to staff_audit
deny select on schema :: secure_audit to biz_user

go

select 
emp_no,
len(last_name) as lengthofname
from employees

select
emp_no,
first_name,
last_name,
left(first_name,1) as initial,
left(first_name,1)+'.'+last_name as Shortname
from employees

select emp_no,
current_location,
replace(current_location,'n.','north') as updatename
from Current_Personnel
where CHARINDEX('n.',current_location)>0

declare @counter int=1
while @counter<25
begin
print @counter
set @counter =@counter+1
end

declare @tdate table(wnum int,wdate date)
declare @num int =1
declare @wfirst date='2020-12-31'
while @num > -1
begin
insert into @tdate(wnum,wdate)
select 
@num,
DATEADD(wk,@num,@wfirst)
set @num=@num+1
if @num>52 break
end
select * from @tdate

select * from departments
union all
select * from departments



