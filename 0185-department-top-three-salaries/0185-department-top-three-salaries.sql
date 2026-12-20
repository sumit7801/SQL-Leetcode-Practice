
Select Department, Employee, Salary
from 
(Select d.name as Department, e.name as Employee, salary as Salary, DENSE_RANK() OVER(PARTITION BY d.name ORDER BY salary desc) as Denserank
from Employee e
left join Department d
on e.departmentId = d.id) sub_query
where Denserank <=3


