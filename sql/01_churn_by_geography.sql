/* Write a query that shows: country | total_customers | churned_customers | churn_rate_%
Hint: use COUNT(*), SUM(exited), AVG(exited)*100 Group by geography */
select * from fact_churn;

select 
	count(exited) as total_customers,
    sum(exited) as churned_customers, 
    avg(exited)*100 as churn_rate_pct ,
    country 
from fact_churn f
join dim_geography g 
on f.geo_id=g.geo_id
group by country
ORDER BY churn_rate_pct DESC;