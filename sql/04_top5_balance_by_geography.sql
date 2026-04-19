/* Write a query that shows: geography | customer_id | balance | rank_within_geography
Hint: use RANK() OVER (PARTITION BY geography ORDER BY balance DESC) Show only top 5 per geography using a subquery */
with cte as(
select 
	customer_id,
    balance,
    country,
    Rank() over(partition by g.geo_id order by balance desc) as rank_by_balance
from fact_churn f
join dim_geography g
on f.geo_id=g.geo_id)
select * from cte where rank_by_balance<=5;