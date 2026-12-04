use company

select * from eemp2
select * from ddept2

--Find the second-highest 
--distinct salary department-wise.
select DEPT_ID,max(emp_sal) sec_max from eemp2 e1 
where emp_sal < (select max(emp_Sal) from eemp2 e2 
where e1.dept_id = e2.dept_id )
group by DEPT_ID

--Employees earning more 
--than their department's average salary
select * from eemp2 e1
where emp_Sal > (select avg(emp_sal) from eemp2 e2
where e1.dept_id = e2.DEPT_ID)

select dept_id , avg(emp_Sal) from eemp2 group by
dept_id


--Departments without employees
select * from eemp2 e1 right join ddept2 d1 
on e1.dept_id = d1.dept_id where e1.dept_id is null

select * from ddept2 d
where not exists (select 1 from eemp2 e where 
d.dept_id = e.dept_id)

--Find the top 2 salaries in each department.
WITH ranked_emp AS (
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY dept_id
               ORDER BY emp_sal DESC
           ) AS rn
    FROM eemp2
)
SELECT *
FROM ranked_emp
WHERE rn <= 2;

--second-highest salary in each department

with newtable as (
select *, dense_rank() over(partition by dept_id 
order by emp_sal deac) ranking from eemp2
) select * from newtable where ranking = 2


CREATE TABLE eemp3 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    emp_sal INT,
    manager_id INT
);

INSERT INTO eemp3
(emp_id, emp_name, dept_id, emp_sal, manager_id)
VALUES
(1, 'Amit', 10, 80000, NULL),
(2, 'Rahul', 10, 50000, 1),
(3, 'Priya', 20, 90000, 1),
(4, 'Sneha', 20, 40000, 3),
(5, 'Karan', 30, 60000, 1),
(6, 'Neha', 30, 70000, 5);

select * from eemp3

-- allocate manager to their emp
select * from eemp3 e1 join eemp3 e2
on e1.manager_id = e2.emp_id

--Find employees earning more than their manager
select e1.emp_name,e1.emp_sal,e2.emp_name as manager_name,
e2.emp_Sal as manager_sal from eemp3 e1 join eemp3 e2
on e1.manager_id = e2.emp_id
where e1.emp_sal > e2.emp_sal

--Next challenge: Find employees who earn the same salary 
--as their managers.
select e1.emp_name,e1.emp_sal,e2.emp_name as manager_name,
e2.emp_Sal as manager_sal from eemp3 e1 join eemp3 e2
on e1.manager_id = e2.emp_id
where e1.emp_sal = e2.emp_sal