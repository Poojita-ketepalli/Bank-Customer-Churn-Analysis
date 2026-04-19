SELECT COUNT(*) FROM dim_geography;   -- 3
SELECT COUNT(*) FROM dim_product;     -- 4
SELECT COUNT(*) FROM dim_customer;    -- 10000
SELECT COUNT(*) FROM fact_churn;      -- 10000

-- Test view
SELECT * FROM bank_data_transformed_view LIMIT 5;

-- Quick sanity check — overall churn rate should match Python (20.37%)
SELECT 
    ROUND(AVG(exited) * 100, 2) AS churn_rate_pct
FROM fact_churn;