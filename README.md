# Banking-Credit-Card-Fraud-Detection-Analysis

## 📚 Dataset  
The dataset for this project is available on Kaggle:  
[Fraud Detection – Kartik2112](https://www.kaggle.com/datasets/kartik2112/fraud-detection)

## 🧠 Project Overview  
This project analyses real-world credit card transaction data to detect fraudulent and suspicious activities. It covers the full pipeline: data cleaning, feature engineering, rule-based fraud detection using SQL and Python, followed by business-ready visualizations in Power BI. The goal is to enable stakeholders to identify high-risk merchants, transaction time-windows, and anomaly patterns effectively.

## 🔍 Key Features & Indicators  
- **Odd Hour Transactions** – flagged if transaction occurs during unusual hours.  
- **Rapid Successive Transactions** – multiple transactions by same card in less than 60 seconds.  
- **High Amount Transactions** – transactions in the top 1% by amount.  
- **Location Difference** – large geographic distance between customer and merchant locations.  
- **Suspicious Flag** – a transaction is marked suspicious if at least *two* of the above conditions are true.

## 📊 Analytical Steps  
1. Cleaned and pre-processed data using Pandas (Python).  
2. Loaded processed data into SQL table for business queries.  
3. Executed SQL queries to answer questions like:  
   - Total transactions and proportion that are fraudulent.  
   - Top merchants by fraud count.  
   - Average transaction amount: Fraud versus Non-Fraud.  
   - Fraud activity by hour, merchant category and location.  
   - Suspicious transactions vs actual fraud instances.  
4. Built an interactive Power BI dashboard visualising key metrics, trends and insights.

## 💡 Insights at a Glance  
- Fraud rates are highest during late-night hours.  
- A small subset of merchants account for a disproportionately large volume of fraud.  
- Fraudulent transactions tend to have higher amounts than non-fraudulent ones.  
- Rule-based suspicious flagging helps identify potential risk transactions beyond confirmed frauds.

## 🛠 Technologies Used  
- **Python** (Pandas, NumPy) for data cleaning and feature engineering  
- **SQL** for analytical queries (PostgreSQL / compatible)  
- **Power BI** for visualization and dashboarding  
- **GitHub** for version control and project sharing  

   ```bash
   git clone <repo-url>
