-- window functions

select dem.first_name, dem.last_name, avg(salary) as avgSal
from employee_demographics as dem
join employee_salary as sal 
	on dem.employee_id = sal.employee_id
group by dem.first_name, dem.last_name
;

#window function doesnt impact the column if something changes
select dem.first_name, dem.last_name, gender, avg(salary) over(partition by gender)
from employee_demographics as dem
join employee_salary as sal 
	on dem.employee_id = sal.employee_id;

select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
row_number() over(partition by gender order by salary desc) rowNum,
rank() over(partition by gender order by salary desc) rankNum, 
dense_rank() over(partition by gender order by salary desc) denseRankNum
from employee_demographics as dem
join employee_salary as sal 
	on dem.employee_id = sal.employee_id
;




