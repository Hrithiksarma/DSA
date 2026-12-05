# Write your MySQL query statement below
select query_name,ROUND(AVG(rating/position),2) as quality,
(COUNT(CASE WHEN rating < 3 THEN 1 END)/count(query_name))*100 as poor_query_percentage

 

from Queries

group by query_name

