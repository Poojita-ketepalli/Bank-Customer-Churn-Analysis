/*Write a query that shows: num_of_products | total_customers | churn_rate_%
Hint: GROUP BY num_of_products, ORDER BY num_of_products */
select 
	 p.num_of_products,
     count(customer_id),
     avg(exited)*100
from fact_churn f
join dim_product p 
on f.product_id=p.product_id
group by f.product_id
order by f.product_id;