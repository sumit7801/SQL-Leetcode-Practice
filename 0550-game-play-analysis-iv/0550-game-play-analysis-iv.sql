

Select Round(count(player_id)*1.0/(Select count(DISTINCT player_id) from Activity),2) as fraction
from Activity
where (player_id, DATE_SUB(event_date, INTERVAL 1 DAY)) IN ((Select player_id, MIN(event_date) as first_login_date
from Activity
group by player_id))

/*
| player_id | first_login_date |
| --------- | ---------------- |
| 1         | 2016-03-01       |
| 2         | 2017-06-25       |
| 3         | 2016-03-02       |


SELECT player_id, DATE_SUB(event_date, INTERVAL 1 DAY)
FROM Activity
*/