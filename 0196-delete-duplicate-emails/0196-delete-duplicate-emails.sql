WITH CTE AS (
Select id, email,
ROW_NUMBER() OVER(
    PARTITION BY email
    ORDER BY id
) as rn
from Person 
)

DELETE 
FROM Person
where id IN (SELECT id from CTE where rn>1)
