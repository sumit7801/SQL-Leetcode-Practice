select u.name , SUM(t.amount) AS balance
from Users u
left join Transactions t
on u.account = t.account
group by u.name, u.account
having SUM(t.amount) > 10000

