
Select s.user_id, Round(SUM(if(action = 'confirmed', 1,0))*1.0/count(*),2) as confirmation_rate
from Signups s
Left join Confirmations c
on s.user_id = c.user_id
group by user_id

