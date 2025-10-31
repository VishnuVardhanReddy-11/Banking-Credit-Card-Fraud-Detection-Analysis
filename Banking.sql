-- 1️ Find the total number of transactions.
SELECT COUNT(*) FROM fraud_data;
-- 2️ Find how many transactions are fraudulent vs non-fraudulent.
SELECT COUNT(*) FROM fraud_data GROUP BY is_fraud;
-- 3️ Identify the top 10 merchants with the most fraudulent transactions.
SELECT merchant_name, COUNT(*) AS fraud_transactions
FROM fraud_data
WHERE is_fraud = 1
GROUP BY merchant_name
ORDER BY fraud_transactions DESC
LIMIT 10;

-- 4️ Compare the average transaction amount for fraud vs non-fraud cases.
SELECT avg(amount) FROM fraud_data GROUP BY is_fraud

-- 5️ Find the top 5 locations with the highest number of frauds.
SELECT 
    cust_latitude, 
    cust_longitude, 
    COUNT(*) AS fraud_count
FROM fraud_data
WHERE is_fraud = 1
GROUP BY cust_latitude, cust_longitude
ORDER BY fraud_count DESC
LIMIT 5;

-- 6️ Find the maximum transaction amount per merchant category.
SELECT  merchant_category,max(amount) FROM fraud_data GROUP BY merchant_category

-- 7️ Calculate the overall fraud percentage.
SELECT 
    (COUNT(CASE WHEN is_fraud = 1 THEN 1 END) * 100.0 / COUNT(*)) AS fraud_percentage
FROM fraud_data;


-- 8️ Determine the most common transaction hour for frauds.
SELECT transaction_hour,count(*) as No_of_transactions
from fraud_data group by transaction_hour order by No_of_transactions desc LIMIT 1
-- 9️ List the top 10 customers by total transaction amount.

SELECT merchant_name,count(amount) as Total_amount FROM fraud_data 
GROUP BY merchant_name order by Total_amount desc limit 10
-- 10 Find how many transactions are suspicious vs non-suspicious.

SELECT 
    is_suspicious, 
    COUNT(*) AS total_transactions
FROM fraud_data
GROUP BY is_suspicious;
