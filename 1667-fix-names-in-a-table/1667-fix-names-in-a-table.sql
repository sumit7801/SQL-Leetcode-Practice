
Select user_id, CONCAT(UPPER(substring(name, 1,1)) , LOWER(substring(name, 2, length(name)-1))) as name
from Users
order by user_id;