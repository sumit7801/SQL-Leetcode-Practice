/* very good question and frequently asked in interviews
+----+---------+
| id | student |
+----+---------+
| 1  | Abbot   | --2 ABBOT
| 2  | Doris   | --1 Doris
| 3  | Emerson | --4 Emerson
| 4  | Green   | --3 Green
| 5  | Jeames  | --5 Jeames */

Select
CASE WHEN id%2=0 then id-1
WHEN id%2=1 and id != (select MAX(id) from Seat) then id+1
ELSE id END as id,
student
from Seat
order by id

