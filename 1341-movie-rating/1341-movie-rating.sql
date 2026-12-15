WITH  useridWithMovieCount as (
    
Select user_id , count(movie_id) as movieCount
from MovieRating
group by user_id 

),

movieWithAvgRating  as (
 Select movie_id, AVG(rating) as avg_rating
 from MovieRating
  where created_at >= '2020-02-01' and created_at <= '2020-02-29'
 group by movie_id
),

result1 as (Select /*useridWithMovieCount.user_id, movieCount,*/ u.name as results
from useridWithMovieCount
left join Users as u
on useridWithMovieCount.user_id = u.user_id
where movieCount = (Select max(movieCount) from useridWithMovieCount)
order by name
limit 1 ) ,



result2 as (Select m.title as results
from movieWithAvgRating
left join Movies m
on movieWithAvgRating.movie_id = m.movie_id
where avg_rating = (select max(avg_rating) from movieWithAvgRating)
order by m.title 
limit 1)

Select results
from result1
union all
Select results
from result2;




