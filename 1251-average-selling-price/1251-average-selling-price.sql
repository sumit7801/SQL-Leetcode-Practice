

Select p.product_id, Round(COALESCE((SUM(price*units))*1.0/ifnull(SUM(units),0),0),2) as average_price
from Prices p
left join UnitsSold u
on p.product_id = u.product_id
and purchase_date between p.start_date and p.end_date
group by p.product_id
