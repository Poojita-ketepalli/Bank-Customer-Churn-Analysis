/* Write a query that shows: exited | avg_balance | avg_credit_score | avg_age
Hint: GROUP BY exited */
select
	exited,
	avg(balance),
    avg(credit_score),
    avg(age)
from fact_churn f
join dim_customer c
on f.customer_id=c.customer_id
group by exited;