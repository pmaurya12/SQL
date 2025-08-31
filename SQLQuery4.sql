go
create view 
SView as  
select emp_no,first_name,last_name,position,from_date
from Employees as emp left join managers mgr on emp.sid_employee=mgr.sid_Employee 
go

select * from SView
 
select emp_no,birth_date,first_name,hire_date,gender_name into empfemalebirthdays
from employees emp inner join gender gen 
on emp.gender=gen.gender
where gen.gender='f'
order by emp.birth_date

select * from empfemalebirthdays

select * from employees where emp_no='10021'
select * from Current_Personnel where emp_no='10021'

select 'employees' as t1 , * from employees where emp_no='10021'
select 'emp location' as t2 , * from employee_movements_history where emp_no='10021'
select 'emp movements' as t3 , * from employee_location where emp_no='10021'
select 'emp position' as t4 , * from employee_position_history where emp_no='10021'
select 'emp salary' as t5 , * from salary_history where emp_no='10021' order by 5 desc

insert into Current_Personnel(sid_Employee,emp_no,current_salary,current_location,sid_Department,sid_Location,sid_position)
select 
emp.sid_Employee,
emp.emp_no,
(select(max(current_salary)) from salary_history where emp_no=emp.emp_no) as current_salary,
el.city,
emh.sid_Department,
el.sid_Location,
eph.sid_Position
from employees emp inner join Employee_Location el on emp.sid_Employee= el.sid_Employee 
inner join Employee_Movements_History emh on emp.sid_Employee=emh.sid_Employee
inner join Employee_Position_History eph on emp.sid_Employee=eph.sid_Employee
where emp.emp_no='10021'

select * from geography where city='dunkerque'
select *from Current_Personnel cp inner join geography geo on geo.city=cp.current_location
where sid_Employee=21;

update Current_Personnel 
set sid_Location=geo.sid_location
from Current_Personnel cp inner join geography geo on geo.city=cp.current_location
where sid_Employee=21

update  Employee_Movements_History
set test =cast(cast(sid_employee as varchar(8)) + cast (sid_department as varchar(8)) as int)



 
