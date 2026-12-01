-- CTEs common table expression 
# similar to classes in OOP
# can only use CTE immediately after creating it 

with cteExample (GENDER, AVGSAL, MAXsAL, MINsAL, COUNTsAL)as 
(
select gender, avg(salary) avgSal, max(salary) maxSal, min(salary) minSal, count(salary) countSal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
)
select *
from cteExample
;

select avg(avgSal)
from (
select gender, avg(salary) avgSal, max(salary) maxSal, min(salary) minSal, count(salary) countSal
from employee_demographics as dem
join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
) exampleSubQuery
;


with cteExample as 
(
select employee_id, gender, birth_date
from employee_demographics as dem
where birth_date > '1985-01-01'
),

cteExample2 as 
(
select *
from employee_salary
where salary > 50000

)
select *
from cteExample
join cteExample2
	on cteExample.employee_id = cteExample2.employee_id
;




