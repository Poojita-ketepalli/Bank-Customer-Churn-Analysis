/* Create a risk label for each customer: High Risk   → age > 45 AND num_of_products >= 3 AND is_active_member = 0 Medium Risk → age > 45 OR num_of_products >= 3
Low Risk    → everything else Show: risk_segment | total_customers | churned | churn_rate_% */
with cte as(
select
	age,
    gender,
    credit_score,
    num_of_products,
    balance,
    exited,
    case
		when age>45 and num_of_products>=3 and is_active_member=0 then "High Risk"
        when age>45 or num_of_products>=3 then "Medium Risk"
		else "Low Risk"
	End as risk_segment
from bank_data_transformed_view)
select risk_segment,avg(exited)*100 as churn_pct from cte
group by risk_segment;