# Write your MySQL query statement below

Select p.product_name, s.year, s.price
from Sales as s
left join Product as p
ON s.product_id  = p.product_id  