# Bank Customer Churn Analysis

## Problem Statement
A retail bank wants to identify which customers are likely to 
churn so the retention team can intervene early and reduce 
customer attrition.

## Tools Used
- Python (Pandas, Matplotlib, Seaborn) — EDA
- MySQL — Data storage, Star Schema, SQL analysis
- Power BI — Interactive dashboard
- GitHub — Version control

## Dataset
- Source: Kaggle — Bank Customer Churn Prediction
- 10,000 customer records, 14 features

## Data Architecture
Built a star schema in MySQL with:
- fact_churn (central fact table)
- dim_customer, dim_geography, dim_product (dimension tables)
<br></br>
![alt text](images/image-7.png)

## Insights generated as per EDA
- Only 20.37% of customers churned and 79.63% customers stayed/retained by the bank <br></br>
      ![alt text](images/image-6.png)
      <br></br>
- Germany has the highest churn rate at 32.4%, nearly double that of France and Spain. This suggests a geography-specific issue — possibly a competitor, service quality problem, or product mismatch in the German market. <br></br>
      ![alt text](images/image-4.png)
      <br></br>
- Female customers churn at 25% compared to 16% for male customers — females are approximately 1.5x more likely to leave the bank.<br></br>
      ![alt text](images/image-3.png)
      <br></br>
- Customers with 3 or 4 bank products show extremely high churn rates (83% and 100% respectively), which is counterintuitive. This may indicate that customers who were aggressively cross-sold too many products became dissatisfied and eventually left. Customers with 2 products have the lowest churn rate — the sweet spot for retention.<br></br>
      ![alt text](images/image-2.png)
      <br></br>
- Inactive members have a churn rate of approximately 27% compared to 14% for active members — nearly double. This suggests that customer engagement programs (app usage, regular transactions, product usage nudges) could significantly reduce churn.<br></br>
      ![alt text](images/image-1.png)
      <br></br>
- Age is the strongest numeric predictor of churn (correlation = 0.29), followed by balance (0.12). However no single feature strongly predicts churn in isolation — suggesting churn is driven by a combination of age, geography, product count, and engagement level together.<br></br>
      ![alt text](images/image.png)
      <br></br>

## Key Findings
1. Overall churn rate is 20.37% — 1 in 5 customers leaves
2. Germany has the highest churn rate at 32.4% — double 
   France and Spain
3. Female customers churn at 25% vs 16% for males
4. Customers with 3-4 products churn at 83-100% — 
   aggressive cross-selling backfires
5. Inactive members churn at 2x the rate of active members
6. Age is the strongest predictor of churn (correlation 0.29)
7. High Risk segment (age>45, 3+ products, inactive) 
   has 100% churn rate

## Dashboard
[View Live Dashboard](https://app.powerbi.com/groups/me/reports/f636d690-9b41-432e-a7fe-8a6bce32e8a7/e5da6c227e4172992dcc?experience=power-bi)

![alt text](images/image-9.png)

![alt text](images/image-10.png)

![alt text](images/image-8.png)
