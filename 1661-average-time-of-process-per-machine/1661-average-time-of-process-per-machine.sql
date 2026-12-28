Select machine_id, round(AVG(diff),3) as processing_time
from(
Select machine_id, process_id, (max(timestamp)-min(timestamp)) as diff
from Activity
group by machine_id, process_id) sub_query
group by machine_id;
