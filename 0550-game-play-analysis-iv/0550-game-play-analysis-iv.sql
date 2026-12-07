# Write your MySQL query statement below
select
ROUND(count(b.player_id)/count(*),2) as fraction
FROM (
select player_id, MIN(event_date) as first_date
from Activity
group by player_id
)a left join Activity b on a.player_id=b.player_id 
and b.event_date=DATE_ADD(a.first_date,INTERVAL 1 DAY) 