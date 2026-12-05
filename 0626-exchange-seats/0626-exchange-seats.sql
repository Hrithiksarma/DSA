# Write your MySQL query statement below
SELECT
CASE
WHEN id %2 =1 and id=(select count(*)from Seat) THEN id 
WHEN id %2 =1 then id+1
ELSE id -1
END AS id, student
from seat
order by id 
