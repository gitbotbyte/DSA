# Write your MySQL query statement below
with rankedsalary as(
    select d.name as department, e.name as employee, e.salary as salary, dense_rank() over(partition by e.departmentid order by e.salary desc)as salaryrank from employee e join department d on e.departmentid=d.id
)
select department,employee, salary from rankedsalary where salaryrank<=3