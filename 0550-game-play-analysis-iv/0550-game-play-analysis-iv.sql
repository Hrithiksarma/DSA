
SELECT ROUND(count(a.player_id)/count(*),2) as fraction 
FROM
(select player_id, MIN(event_date) as first_date 
FROM Activity group by player_id
) b

left join Activity a on a.player_id = b.player_id 
and 
a.event_date=DATE_ADD(b.first_date, INTERVAL 1 DAY)