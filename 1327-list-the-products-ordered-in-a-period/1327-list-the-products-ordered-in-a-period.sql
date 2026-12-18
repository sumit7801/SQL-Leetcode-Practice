
Select p.product_name, SUM(unit) as unit
from Products p
INNER JOIN Orders o
ON p.product_id = o.product_id
where order_date REGEXP '^2020-02'
group by p.product_id, p.product_name
having SUM(unit) >= 100
