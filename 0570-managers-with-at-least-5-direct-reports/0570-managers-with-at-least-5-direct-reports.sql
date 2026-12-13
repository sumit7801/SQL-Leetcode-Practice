Select name
from Employee 
where id IN (Select managerId
from Employee
group by managerId
having count(id) >= 5)


