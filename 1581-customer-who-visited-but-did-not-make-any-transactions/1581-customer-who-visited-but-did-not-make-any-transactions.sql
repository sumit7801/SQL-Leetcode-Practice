
Select customer_id, count(*) as count_no_trans 
from Visits
where visit_id NOT IN (Select visit_id from Transactions)
group by customer_id;
