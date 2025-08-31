select city,
count(sid_employee) as emp_count
from Employee_Location
where CountryRegionName='australia'
group by city

select count (distinct emp_no) as emp_count
from Salary_History

select 
sum(cast(current_salary as decimal(18,2)))
from Current_Personnel

select 
emp_no,
min(current_salary) as minsalary,
max(current_salary) as maxsalary,
abs(min(current_salary)-max(current_salary)) as salarymov
from Salary_History
group by emp_no 

select emp_no 
from salary_history
group by emp_no
having sum(current_salary)>600000

declare @myname as varchar(80)='amit'
print @myname

declare @myphonenumber as int
set @myphonenumber ='1302767170'
select @myphonenumber

select @@VERSION,@@SERVERNAME

select * from Gender 
select @@ROWCOUNT

create procedure ec @country varchar(30) as
select
city,
count(sid_employee) as emp_count
from Employee_Location
where CountryRegionName=@country
group by city
order by emp_count desc

exec ec @country ='australia'

declare @count_in varchar(50)='france'

exec ec @country=@count_in






