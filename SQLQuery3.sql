select * from Employees 
select * from gender

select emp_no,birth_date,first_name,gender_name,gen.gender
from employees emp inner join gender gen on emp.gender=gen.gender

select emp_no,first_name,last_name,position,from_date
from Employees as emp left join managers mgr on emp.sid_employee=mgr.sid_Employee 
order by 4 desc

select gen.gender,gender_name,emp_no,first_name,last_name
from  employees emp right join gender gen on emp.gender=gen.gender

select emp_no,city,CountryRegionName
from current_personnel cp full join geography geo on cp.sid_location=geo.sid_location
order by emp_no 

select emp.emp_no,first_name,last_name,position,from_date,slh.current_salary,slh.sal_from_date,
slh.sal_to_date
from employees emp inner join managers mgr on emp.sid_Employee=mgr.sid_Employee inner join Salary_History as slh on emp.sid_Employee=slh.sid_Employee

select emp.emp_no,first_name,last_name,emplo.
PostalCode localcode,
geo.postalcode globalcode
from employees emp inner join employee_location emplo on emp.sid_employee=emplo.sid_employee
left join geography geo on emplo.postalcode=geo.postalcode

--self join

select emp1.sid_Employee,emp1.sid_Manager,emp1.FullName,
emp2.FullName
from management.employeemanagertree emp1 left join management.employeemanagertree emp2 on emp1.sid_manager=emp2.sid_employee

