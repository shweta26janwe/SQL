use company

select * from eemp2

--Write a query to display employees 
--whose salary is greater than 40,000.
select * from eemp2 where emp_sal > 40000

--Display departments whose average salary is greater than 40,000
select dept_id,avg(emp_Sal) from eemp2 
group by  dept_id 
having avg(emp_Sal) > 40000



--Display employee name, salary, department 
--name, and manager name using both tables.
  
--Find the second-highest distinct salary 
--without using LIMIT or TOP.

select *,DENSE_RANK() over(order by emp_sal desc) rankingfrom eemp2 where DENSE_RANK() over(order by emp_sal desc) = 2

--Display the employee name, department, and salary 
--of employees 
--who earn the highest salary in their department

with newtable as (
select *, max(emp_Sal) over(partition by dept_id) Max_sal
from eemp2 )
select * from newtable 
where emp_sal = Max_Sal

--Find employees who have the same salary as another employee.

select emp_sal,count(*) ant from eemp2
group by emp_sal 
having count(*) > 1


select e.emp_name,b.emp_name,e.emp_sal from eemp2 e join eemp2 b
on e.emp_sal=b.emp_sal and e.emp_id != b.emp_id


