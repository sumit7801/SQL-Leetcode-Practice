
Select Department, Employee, Salary
from
(Select d.name as Department, e.name as Employee, e.salary as Salary, Rank() over(Partition by d.id order by e.salary desc) as salaries_rank
from Employee e
left join Department d
on e.departmentId = d.id) sub_query
where salaries_rank <=1

