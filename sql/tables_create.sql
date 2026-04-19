CREATE DATABASE IF NOT EXISTS bank_churn_db;
USE bank_churn_db;


CREATE TABLE customers (
    CreditScore     INT,
    Geography       VARCHAR(20),
    Gender          VARCHAR(10),
    Age             INT,
    Tenure          INT,
    Balance         DECIMAL(15,2),
    NumOfProducts   INT,
    HasCrCard       INT,
    IsActiveMember  INT,
    EstimatedSalary DECIMAL(15,2),
    Exited          INT,
    AgeGroup        VARCHAR(10),
    BalanceRange    VARCHAR(10)
);

-- ─── Dimension 1: Geography ──────────────────────────────
CREATE TABLE dim_geography (
    geo_id      INT PRIMARY KEY AUTO_INCREMENT,
    country     VARCHAR(20) NOT NULL UNIQUE
);

-- ─── Dimension 2: Customer ───────────────────────────────
CREATE TABLE dim_customer (
    customer_id     INT PRIMARY KEY AUTO_INCREMENT,
    gender          VARCHAR(10),
    age             INT,
    credit_score    INT,
    tenure          INT
);

-- ─── Dimension 3: Product ────────────────────────────────
CREATE TABLE dim_product (
    product_id          INT PRIMARY KEY AUTO_INCREMENT,
    num_of_products     INT NOT NULL UNIQUE
);

-- ─── Fact Table: Churn ───────────────────────────────────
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