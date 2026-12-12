WITH CTE AS (
Select id, recordDate, temperature,
LAG(temperature,1,null) OVER(
    ORDER BY recordDate
) as previous_temperature,
LAG(recordDate,1,null) OVER(
    ORDER BY recordDate
) as previous_record_date
from Weather)

Select id
from CTE 
where (temperature > previous_temperature) and (DATEDIFF(recordDate, previous_record_date))=1
