/* Hint: use a subquery or CTE
Find customers where credit_score >= 90th percentile,Then calculate their churn rate
Hint for percentile: SELECT PERCENTILE value using PERCENT_RANK() or just hardcode the value you find first with: SELECT credit_score FROM vw_customers_enriched 
ORDER BY credit_score DESC LIMIT 1000 */

with customer_table as(
select 
	*,Row_number() OVER () AS p90_percentile
from dim_customer
order by credit_score)
select
    avg(exited)*100 as top_10_percentile
from fact_churn f
join customer_table c
on f.customer_id=c.customer_id
where p90_percentile>(select max(p90_percentile)*0.9 from customer_table);