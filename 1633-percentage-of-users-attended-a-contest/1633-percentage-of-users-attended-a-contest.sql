
#215 6,7   => 2/3*100
#209 2,7,6 => 3/3*100
#208 2,6,7 => 3/3*100
WITH CTE AS (
Select contest_id, count(*) as no_of_users_participated
from Register
group by contest_id
)

Select contest_id, Round(no_of_users_participated*100.0/count(*),2) as percentage
from CTE
cross join Users
group by contest_id
order by percentage desc, contest_id asc;







