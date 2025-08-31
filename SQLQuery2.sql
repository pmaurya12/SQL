select JobTitle,MaritalStatus,Gender,VacationHours from humanresources.employee 
where gender='m' and VacationHours>40
order by VacationHours desc

select JobTitle,MaritalStatus,Gender,VacationHours from humanresources.employee 
where (gender='m'or gender='f') and VacationHours>40
order by VacationHours desc

select JobTitle,MaritalStatus,Gender,VacationHours from humanresources.employee 
where 
--(gender='m'or gender='f') 
gender in('m','f')and VacationHours>40
order by VacationHours desc

select * from humanresources.employee
where vacationhours between 40 and 50

select * from humanresources.employee
where organizationnode is null

select persontype,firstname,lastname from person.person
where firstname like 'g___' 

select top 50 orderqty as oq
from sales.salesorderdetail

select nationalidnumber,salariedflag,vacationhours, 
case
when vacationhours between 20 and 50 then 'good'
when vacationhours >50 then 'better'
else 'not specified'
end as status
from humanresources.employee

select top 10 hiredate ,
year(hiredate) as year,month(hiredate) as month,day (hiredate) as day 
from humanresources.employee

select nationalidnumber,birthdate,hiredate,DATEDIFF(yy,birthdate,hiredate) as joinage
from humanresources.employee

select nationalidnumber,jobtitle,hiredate,dateadd(dd,5,hiredate) as joinday
from humanresources.employee

