#                                                      HR Anaylsis
create database Anaylsis;
use Anaylsis;
select count(*)from `hr-employee-attrition`;
select ï»¿Age,count(*)
from `hr-employee-attrition` 
where Attrition="Yes"
group by ï»¿Age;
select ï»¿Age,count(*) 
from `hr-employee-attrition`
where attrition="No"
group by ï»¿Age;
select Department,count(*)
from`hr-employee-attrition`
group by department;
select Gender,count(*)
from`hr-employee-attrition`
group by Gender;
show tables;
select JobRole,count(*)
from`hr-employee-attrition`
group by JobRole;
select department,avg(ï»¿Age)
from `hr-employee-attrition`
group by department;
select department,max(MonthlyIncome)
from`hr-employee-attrition`
group by department;
select department,min(MonthlyIncome)
from`hr-employee-attrition`
group by department;
select ï»¿Age,count(Educationfield)
from `hr-employee-attrition`
group by ï»¿Age;
select ï»¿Age,count(businesstravel)
from `hr-employee-attrition`
group by ï»¿Age;
select department,avg(monthlyincome)
from`hr-employee-attrition`
group by department;
select gender,avg(ï»¿Age)
from `hr-employee-attrition`
group by gender;
select ï»¿Age,count(overtime)
from`hr-employee-attrition`
where overtime ="Yes"
group by ï»¿Age;
select JobRole,count(attrition)
from`hr-employee-attrition`
group by JobRole;
select department,count(attrition)
from `hr-employee-attrition`
group by department;
select maritalstatus,count(ï»¿Age)
from `hr-employee-attrition`
group by maritalstatus;
select education,avg(monthlyincome)
from `hr-employee-attrition`
group by education;
select department ,avg(DistanceFromhome)
from`hr-employee-attrition`
group by department;
select ï»¿Age,monthlyincome
from `hr-employee-attrition`
group by ï»¿Age,monthlyincome
order by monthlyincome desc
limit 5;
select jobrole,count(*)
from`hr-employee-attrition`
group by jobrole
having count(*);
select attrition,overtime,count(*)
from`hr-employee-attrition`
group by attrition,overtime;
select ï»¿Age,
monthlyincome,
case
when monthlyincome<5000 then 'low risk'
when monthlyincome between 10000 and 15000 then 'medium risk'
else  'high risk' end 'risk-cetagory'
from `hr-employee-attrition`;
select department,max(monthlyincome) as highest_monthlyincome
from`hr-employee-attrition`
group by department
order by department desc;
select jobrole,avg(YearsAtCompany)
from `hr-employee-attrition`
group by jobrole;
select education,count(attrition)
from `hr-employee-attrition`
group by education;
select BusinessTravel,attrition,count(*) as total_employee
from `hr-employee-attrition`
group by BusinessTravel,attrition;
select attrition,max(department),count(*) as total_attrition
from `hr-employee-attrition`
group by attrition
order by attrition desc;
select department,count(*) as total_attrition
from `hr-employee-attrition`
where attrition="Yes"
group by department
order by total_attrition desc
limit 3;
select department,avg(jobsatisfaction),count(*) as total_jobsatisfaction
from `hr-employee-attrition`
group by department;
select count(ï»¿Age)
from `hr-employee-attrition`;
select count(attritionrate)
from`hr-employee-attrition`;
select avg(ï»¿Age)
from`hr-employee-attrition`;
select avg(monthlyincome)
from`hr-employee-attrition`;




select*from `hr-employee-attrition`; 
show columns from `hr-employee-attrition`;