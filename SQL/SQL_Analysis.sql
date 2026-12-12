-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Data Validation 
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

CREATE DATABASE	Telo_Churn;
USE telo_churn;

-- 1. Display the first 10 rows of the table
select * From churndata
LIMIT 10;

-- 2. Rename the CustomerID column by removing the BOM characters
ALTER TABLE churndata
RENAME COLUMN `ï»¿CustomerID` TO CustomerID;

-- 3. Check the table structure, column names, and data types
DESCRIBE churndata;

-- 4. Count the total number of customers/records
SELECT COUNT(*) AS total_customers
FROM churndata;

-- 5. Check for NULL values in all important columns
SELECT
    COUNT(*) AS total_rows,
    SUM(CustomerID IS NULL) AS customerid_null,
    SUM(MultipleLines IS NULL) AS multiplelines_null,
    SUM(OnlineSecurity IS NULL) AS onlinesecurity_null,
    SUM(OnlineBackup IS NULL) AS onlinebackup_null,
    SUM(DeviceProtection IS NULL) AS deviceprotection_null,
    SUM(TechSupport IS NULL) AS techsupport_null,
    SUM(StreamingTV IS NULL) AS streamingtv_null,
    SUM(StreamingMovies IS NULL) AS streamingmovies_null,
    SUM(Contract IS NULL) AS contract_null,
    SUM(InternetService IS NULL) AS internetservice_null,
    SUM(PaymentMethod IS NULL) AS paymentmethod_null,
    SUM(MonthlyCharges IS NULL) AS monthlycharges_null,
    SUM(TotalCharges IS NULL) AS totalcharges_null,
    SUM(Tenure IS NULL) AS tenure_null,
    SUM(Gender IS NULL) AS gender_null,
    SUM(SeniorCitizen IS NULL) AS seniorcitizen_null,
    SUM(Partner IS NULL) AS partner_null,
    SUM(Dependents IS NULL) AS dependents_null,
    SUM(PhoneService IS NULL) AS phoneservice_null,
    SUM(PaperlessBilling IS NULL) AS paperlessbilling_null,
    SUM(Churn IS NULL) AS churn_null
FROM churndata;

-- 6. Check for duplicate CustomerIDs
SELECT CustomerID, COUNT(*) AS count
FROM churndata
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- 7. Check unique values in Gender
SELECT DISTINCT Gender
FROM churndata;

-- 8. Check unique values in SeniorCitizen
SELECT DISTINCT SeniorCitizen
FROM churndata;

-- 9. Check unique values in Partner
SELECT DISTINCT Partner
FROM churndata;

-- 10. Check unique values in Dependents
SELECT DISTINCT Dependents
FROM churndata;

-- 11. Check unique values in PhoneService
SELECT DISTINCT PhoneService
FROM churndata;

-- 12. Check unique values in PaperlessBilling
SELECT DISTINCT PaperlessBilling
FROM churndata;

-- 13. Check unique values in MultipleLines
SELECT DISTINCT MultipleLines
FROM churndata;

-- 14. Check unique values in OnlineSecurity
SELECT DISTINCT OnlineSecurity
FROM churndata;

-- 15. Check unique values in OnlineBackup
SELECT DISTINCT OnlineBackup
FROM churndata;

-- 16. Check unique values in DeviceProtection
SELECT DISTINCT DeviceProtection
FROM churndata;

-- 17. Check unique values in TechSupport
SELECT DISTINCT TechSupport
FROM churndata;

-- 18. Check unique values in StreamingTV
SELECT DISTINCT StreamingTV
FROM churndata;

-- 19. Check unique values in StreamingMovies
SELECT DISTINCT StreamingMovies
FROM churndata;

-- 20. Check unique values in Contract
SELECT DISTINCT Contract
FROM churndata;

-- 21. Check unique values in InternetService
SELECT DISTINCT InternetService
FROM churndata;

-- 22. Check unique values in PaymentMethod
SELECT DISTINCT PaymentMethod
FROM churndata;

-- 23. Check unique values in Churn
SELECT DISTINCT Churn
FROM churndata;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Basic Customer Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 24. Calculate the total number of customers
SELECT COUNT(*) AS total_customers
FROM churndata;

-- 25. Count the number of churned customers
SELECT COUNT(*) AS churned_customers
FROM churndata
WHERE Churn = 'Yes';

-- 26. Count the number of customers who stayed
SELECT COUNT(*) AS retained_customers
FROM churndata
WHERE Churn = 'No';

-- 27. Calculate overall churn rate
SELECT
    (COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*)) AS churn_rate
FROM churndata;

-- 28. Calculate percentage of retained customers
SELECT
    (COUNT(CASE WHEN Churn = 'No' THEN 1 END) * 100.0 / COUNT(*)) AS retention_rate
FROM churndata;

-- 29. Count customers by churn status
SELECT Churn,COUNT(*) AS customer_count FROM churndata
GROUP BY Churn;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Customer Demographic Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 30.	Count customers by gender 
SELECT gender,COUNT(*) AS Customers_count FROM churndata
GROUP BY gender;

-- 31.	Calculate churn rate by gender 
SELECT gender,(COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100)/COUNT(*) AS Chrun_Rate FROM churndata
GROUP BY gender;

-- 32.	Calculate churn rate for senior vs non-senior customers 
SELECT seniorcitizen,(COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100)/COUNT(*) AS Chrun_Rate FROM churndata
GROUP BY seniorcitizen;

-- 33.	Calculate churn rate by partner status 
SELECT partner,(COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100)/COUNT(*) AS Chrun_Rate FROM churndata
GROUP BY partner;

-- 34.	Calculate churn rate by dependents status 
SELECT dependents,(COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100)/COUNT(*) AS Chrun_Rate FROM churndata
GROUP BY dependents;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Phone & Internet Service Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 35.	Count customers by phone service 
SELECT phoneservice, COUNT(*) AS Customer_Count FROM churndata
GROUP BY phoneservice;

-- 36.	Calculate churn rate by phone service 
SELECT phoneservice, (COUNT(CASE WHEN churn='Yes' THEN 1 END)*100)/COUNT(*) Churn_rate FROM churndata
GROUP BY phoneservice;

-- 37.	Calculate churn rate by multiple lines 
SELECT multiplelines, COUNT(CASE WHEN Churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY multiplelines;

-- 38.	Calculate churn rate by internet service 
SELECT internetservice, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100 / COUNT(*) AS Churn_rate FROM churndata
GROUP BY internetservice;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Additional Service Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 39.	Calculate churn rate by online security 
SELECT onlinesecurity, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY onlinesecurity;

-- 40.	Calculate churn rate by online backup 
SELECT onlinebackup, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY onlinebackup;

-- 41.	Calculate churn rate by device protection 
SELECT deviceprotection , COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY deviceprotection;

-- 42.	Calculate churn rate by technical support 
SELECT techsupport, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY techsupport;

-- 43.	Calculate churn rate by streaming TV 
SELECT streamingTV , COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY streamingTV ;

-- 44.	Calculate churn rate by streaming movies 
SELECT streamingmovies, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY streamingmovies;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Contract & Billing Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 45.	Calculate churn rate by contract type 
SELECT contract, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY contract;

-- 46.	Calculate churn rate by payment method 
SELECT paymentmethod, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY paymentmethod;

-- 47.	Calculate churn rate by paperless billing 
SELECT paperlessbilling, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS Churn_rate FROM churndata
GROUP BY paperlessbilling;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Charges & Tenure Anaysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 48.	Find average monthly charges 
SELECT AVG(monthlycharges) FROM churndata;

-- 49.	Compare average monthly charges between churned and retained customers 
SELECT churn,avg(monthlycharges) AS Avg_month_charges FROM churndata
GROUP BY churn;

-- 50.	Find average total charges by churn status 
SELECT churn,avg(totalcharges) AS Avg_total_charges FROM churndata
GROUP BY churn;

-- 51.	Find average tenure by churn status 
SELECT churn,avg(tenure) AS Avg_tenure FROM churndata
GROUP BY churn;

-- 52.	Create tenure groups and calculate churn rate for each group 
SELECT CASE 
	WHEN tenure>0 AND Tenure<=20 THEN 'LOW Tenure'
    WHEN tenure>20 AND tenure<=40 THEN 'Medium Tenure'
    ELSE 'High Tenure'
    END AS Tenure_level
, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS churn_rate FROM churndata
GROUP BY Tenure_level;

-- 53.	Create monthly charge groups and calculate churn rate 
SELECT CASE 
	WHEN monthlycharges>0 AND monthlycharges<=80 THEN 'LOW monthlycharges'
    ELSE 'High monthlycharges'
    END AS monthlycharges_level
, COUNT(CASE WHEN churn='Yes' THEN 1 END)*100/COUNT(*) AS churn_rate FROM churndata
GROUP BY monthlycharges_level;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Combined Analysis
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 54. Number of churned and retained customers for each contract type.
SELECT contract,
COUNT(CASE WHEN Churn='Yes' THEN 1 END) AS churn_Customers,
COUNT(CASE WHEN churn='No' THEN 1 END) AS Retained_customers FROM churndata
GROUP BY contract;

-- 55. Customer counts for each combination of contract and internet service, separated by churn status.
SELECT contract,internetservice,Churn,COUNT(*) AS customer_count FROM churndata
GROUP BY contract,internetservice,Churn;

-- 56. Customer counts for each contract and payment method combination, separated by churn status.
SELECT contract,paymentmethod,
COUNT(CASE WHEN Churn='Yes' THEN 1 END) AS churn_Customers,
COUNT(CASE WHEN churn='No' THEN 1 END) AS Retained_customers FROM churndata
GROUP BY contract,paymentmethod;

-- 57. Analyse churn across internet service and contract combinations.
SELECT contract,internetservice,
COUNT(CASE WHEN Churn='Yes' THEN 1 END) AS churn_Customers,
COUNT(CASE WHEN churn='No' THEN 1 END) AS Retained_customers FROM churndata
GROUP BY contract,internetservice;

-- 58. Create Low, Medium and High tenure groups; compare churn across contract types.
SELECT contract,
CASE 
	WHEN tenure>0 AND Tenure<=20 THEN 'LOW Tenure'
    WHEN tenure>20 AND tenure<=40 THEN 'Medium Tenure'
    ELSE 'High Tenure'
END AS Tenure_level,
COUNT(CASE WHEN Churn='Yes' THEN 1 END) AS churn_Customers,
COUNT(CASE WHEN churn='No' THEN 1 END) AS Retained_customers FROM churndata
GROUP BY contract, Tenure_level;

-- 59. Payment method + contract + churn
SELECT PaymentMethod, Contract, Churn, COUNT(*) AS Customer_Count FROM churndata
GROUP BY PaymentMethod, Contract, Churn;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Advanced SQL
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 60. Contract types with churn rate above 30%
SELECT Contract, COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate FROM churndata
GROUP BY Contract
HAVING churn_rate > 30;

-- 61. Find internet service groups with more than 100 churned customers.
SELECT internetservice, COUNT(CASE WHEN churn='Yes' THEN 1 END) AS churn_customers FROM churndata
GROUP BY internetservice
HAVING churn_customers>100;

-- 62. Find customers whose monthly charges are above the overall average.
SELECT customerID FROM churndata
WHERE monthlycharges > (SELECT AVG(monthlycharges) FROM churndata);

-- 63. Churned customers whose monthly charges are above the overall average
SELECT customerID,churn FROM churndata
WHERE monthlycharges > (SELECT AVG(monthlycharges) FROM churndata) AND churn='Yes';

-- 64. Calculate churn rate by contract type and sort highest to lowest
SELECT Contract,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate,
    RANK() OVER (
        ORDER BY COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) DESC
    ) AS Churn_Rank
FROM churndata
GROUP BY Contract;

-- 65. Rank customer groups by churn rate
SELECT InternetService, Contract,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate,
    RANK() OVER (
        ORDER BY COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) DESC
    ) AS Churn_Rank
FROM churndata
GROUP BY InternetService, Contract;

-- 66. Window Functions – Rank customers based on monthly charges
SELECT
    CustomerID,
    MonthlyCharges,
    RANK() OVER (ORDER BY MonthlyCharges DESC) AS Charge_Rank
FROM churndata;

-- 67. Window Functions – Compare individual monthly charges with their contract group's average
SELECT CustomerID, Contract, MonthlyCharges, AVG(MonthlyCharges) OVER (PARTITION BY Contract) AS Contract_Avg_Charges
FROM churndata;

-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Final Business Questions
-- -------------------------------------------------------------------------------------------------------------------------------------------------------------------------

-- 68.	Which customer group has the highest churn?
SELECT Contract, InternetService,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) AS Churned_Customers,
    COUNT(*) AS Total_Customers,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate
FROM churndata
GROUP BY Contract, InternetService
ORDER BY Churn_Rate DESC;

-- 69.	Which contract type has the highest churn? 
SELECT Contract, COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate FROM churndata
GROUP BY Contract
ORDER BY Churn_Rate DESC;

-- 70.	Which services are associated with higher/lower churn? 
SELECT InternetService, OnlineSecurity, TechSupport, COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate FROM churndata
GROUP BY InternetService, OnlineSecurity, TechSupport
ORDER BY Churn_Rate DESC;

-- 71.	Does tenure affect churn? 
SELECT
    CASE
        WHEN Tenure <= 12 THEN '0-12 Months'
        WHEN Tenure <= 24 THEN '13-24 Months'
        WHEN Tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate
FROM churndata
GROUP BY Tenure_Group
ORDER BY Churn_Rate DESC;

-- 72.	Does monthly charge affect churn? 
SELECT
    CASE
        WHEN MonthlyCharges <= 35 THEN 'Low Charges'
        WHEN MonthlyCharges <= 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS Charge_Group,
    COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate
FROM churndata
GROUP BY Charge_Group
ORDER BY Churn_Rate DESC;

-- 73.	Which payment method has higher churn? 
SELECT PaymentMethod, COUNT(CASE WHEN Churn = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS Churn_Rate
FROM churndata
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

-- 74.	Which customers should the company prioritize for retention?
SELECT CustomerID, Contract, Tenure, MonthlyCharges, InternetService, PaymentMethod FROM churndata
WHERE Churn = 'Yes'
ORDER BY Tenure ASC, MonthlyCharges DESC;

