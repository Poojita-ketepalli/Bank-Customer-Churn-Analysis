-- Step 1: Load dim_geography
INSERT INTO dim_geography (country)
SELECT DISTINCT Geography FROM customers;

select * from dim_geography;

-- Step 2: Load dim_product
INSERT INTO dim_product (num_of_products)
SELECT DISTINCT NumOfProducts FROM customers
ORDER BY NumOfProducts;
select * from dim_product;

-- Step 3: Load dim_customer
INSERT INTO dim_customer (gender, age, credit_score, tenure)
SELECT Gender, Age, CreditScore, Tenure FROM customers;

select * from dim_customer;

-- Step 4: Load fact_churn
-- This joins everything together using the dimension IDs
INSERT INTO fact_churn (
    customer_id, geo_id, product_id,
    balance, estimated_salary,
    has_cr_card, is_active_member, exited
)
SELECT 
    dc.customer_id,
    dg.geo_id,
    dp.product_id,
    c.Balance,
    c.EstimatedSalary,
    c.HasCrCard,
    c.IsActiveMember,
    c.Exited
FROM customers c
JOIN dim_geography dg ON c.Geography      = dg.country
JOIN dim_product   dp ON c.NumOfProducts  = dp.num_of_products
JOIN dim_customer  dc ON c.Age            = dc.age
                     AND c.Gender         = dc.gender
                     AND c.CreditScore    = dc.credit_score
                     AND c.Tenure         = dc.tenure;