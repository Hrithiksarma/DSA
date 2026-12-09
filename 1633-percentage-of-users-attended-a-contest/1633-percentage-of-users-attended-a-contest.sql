
select contest_id, ROUND( count(user_id)*100/( select count(user_id) from Users)
,2) as percentage 
FROM Register 
group by contest_id
order by percentage desc, contest_id asc