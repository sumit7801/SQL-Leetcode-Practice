Select query_name, Round(AVG(rating*1.0/position),2) as quality, Round(SUM(if(rating < 3, 1, 0))*100.0/count(rating),2) as poor_query_percentage
from Queries
group by query_name





