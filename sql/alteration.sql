-- Check all tables loaded correctly
SELECT COUNT(*) FROM dim_geography;   -- should be 3
SELECT COUNT(*) FROM dim_product;     -- should be 4
SELECT COUNT(*) FROM dim_customer;    -- should be 10000
SELECT COUNT(*) as fact_chrn FROM fact_churn;      -- should be 10000

-- Test the view
SELECT * FROM bank_data_transformed_view LIMIT 5;


ALTER TABLE customers ADD COLUMN row_num INT;

SET SQL_SAFE_UPDATES = 0;
-- Update row_num using ROW_NUMBER() window function
UPDATE customers c
JOIN (
    SELECT CreditScore, Geography, Gender, Age, Tenure,
           Balance, EstimatedSalary, HasCrCard, IsActiveMember, Exited,
           ROW_NUMBER() OVER () AS rn
    FROM customers
) sub ON c.CreditScore      = sub.CreditScore
     AND c.Geography        = sub.Geography
     AND c.Gender           = sub.Gender
     AND c.Age              = sub.Age
     AND c.Tenure           = sub.Tenure
     AND c.Balance          = sub.Balance
     AND c.EstimatedSalary  = sub.EstimatedSalary
     AND c.HasCrCard        = sub.HasCrCard
     AND c.IsActiveMember   = sub.IsActiveMember
     AND c.Exited           = sub.Exited
SET c.row_num = sub.rn;

SET SQL_SAFE_UPDATES = 1;

SELECT row_num, CreditScore, Age, Gender FROM customers LIMIT 10;
-- You should see row_num going 1, 2, 3, 4, 5...

SELECT COUNT(DISTINCT row_num) FROM customers;
-- Should return 10000 — meaning every row got a unique number

-- Verify
SELECT row_num, CreditScore, Age, Gender FROM customers LIMIT 5;

-- Drop fact table first (because it has foreign key to dim_customer)
DROP TABLE fact_churn;
DROP TABLE dim_customer;

-- Recreate with row_num as the key
CREATE TABLE dim_customer (
    customer_id     INT PRIMARY KEY,
    gender          VARCHAR(10),
    age             INT,
    credit_score    INT,
    tenure          INT
);

INSERT INTO dim_customer (customer_id, gender, age, credit_score, tenure)
SELECT row_num, Gender, Age, CreditScore, Tenure
FROM customers;

-- Verify
SELECT COUNT(*) FROM dim_customer;  -- should be exactly 10000

CREATE TABLE fact_churn (
    churn_id            INT PRIMARY KEY AUTO_INCREMENT,
    customer_id         INT,
    geo_id              INT,
    product_id          INT,
    balance             DECIMAL(15,2),
    estimated_salary    DECIMAL(15,2),
    has_cr_card         INT,
    is_active_member    INT,
    exited              INT,
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (geo_id)      REFERENCES dim_geography(geo_id),
    FOREIGN KEY (product_id)  REFERENCES dim_product(product_id)
);

INSERT INTO fact_churn (
    customer_id, geo_id, product_id,
    balance, estimated_salary,
    has_cr_card, is_active_member, exited
)
SELECT 
    c.row_num,
    dg.geo_id,
    dp.product_id,
    c.Balance,
    c.EstimatedSalary,
    c.HasCrCard,
    c.IsActiveMember,
    c.Exited
FROM customers c
JOIN dim_geography dg ON c.Geography     = dg.country
JOIN dim_product   dp ON c.NumOfProducts = dp.num_of_products;

-- Verify
SELECT COUNT(*) FROM fact_churn;  -- should now be exactly 10000bank_data_transformed_view