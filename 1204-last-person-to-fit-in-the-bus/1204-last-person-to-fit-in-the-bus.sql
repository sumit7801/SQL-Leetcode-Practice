Select person_name 
from
(Select *, SUM(weight) over(order by turn) as running_sum
from Queue) sub_query
where sub_query.running_sum <= 1000
order by turn desc
limit 1
