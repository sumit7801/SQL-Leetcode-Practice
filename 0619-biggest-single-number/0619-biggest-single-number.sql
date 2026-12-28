
Select 
case when count(*)=0 then null
else num end as num

from(
Select num
from MyNumbers
group by num
having count(*) = 1 
order by num desc
limit 1) sub_query