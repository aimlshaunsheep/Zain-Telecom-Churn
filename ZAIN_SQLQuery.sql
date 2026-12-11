
------------------------------------------Zain Telecom Business Queries--------------------------------------------------

-- Creating a Database
CREATE DATABASE churndb;
use churndb;

-- Create a Table
CREATE TABLE traindb (
    id               INT            NOT NULL PRIMARY KEY,
    gender           VARCHAR(10),
    SeniorCitizen    VARCHAR(3),
    Partner          VARCHAR(3),
    Dependents       VARCHAR(3),
    tenure           INT,
    PhoneService     VARCHAR(3),
    MultipleLines    VARCHAR(3),
    InternetService  VARCHAR(15),
    OnlineSecurity   VARCHAR(3),
    OnlineBackup     VARCHAR(3),
    DeviceProtection VARCHAR(3),
    TechSupport      VARCHAR(3),
    StreamingTV      VARCHAR(3),
    StreamingMovies  VARCHAR(3),
    Contract         VARCHAR(20),
    PaperlessBilling VARCHAR(3),
    PaymentMethod    VARCHAR(30),
    MonthlyCharges   DECIMAL(8,2),
    TotalCharges     DECIMAL(10,2),
    Churn            VARCHAR(3)      
);


-- Importing the csv file here
BULK INSERT traindb
FROM 'C:\Users\steven\anaconda3\Data_Analytics\Zain predictive analysis\traindb.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    MAXERRORS = 0
);

-- Checking the data
select * from traindb;


--------------------------------------------------QUERIES-----------------------------------------------------------------

--1) Calculating Churn percentage
SELECT
(
(CAST((select count(churn) from traindb where churn='Yes')as decimal (10,4))) / 
(CAST((SELECT count(*) from traindb)as decimal (10,4)))
) * 100
as Churnpct

--2) Calculating Monthly Revenue Profit
select sum(Monthlycharges) from traindb
where churn = 'No'

--3) Calculating Monthly Revenue Loss
select sum(Monthlycharges) from traindb
where churn = 'Yes'


--4) Churn by Contract Type — Which contract type has the highest churn rate?

SELECT Contract,
       COUNT(*) AS total,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       CAST(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS churn_pct
FROM traindb
GROUP BY Contract
ORDER BY churn_pct DESC;

--5) Churn by Payment Method — Do electronic check users churn more?

SELECT PaymentMethod,
       COUNT(*) AS total,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       CAST(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS churn_pct
FROM traindb
GROUP BY PaymentMethod
ORDER BY churn_pct DESC;

--6) Average Tenure: Churned vs. Retained — How long do churners stay?

SELECT Churn, AVG(tenure) AS avg_tenure, AVG(MonthlyCharges) AS avg_monthly
FROM traindb
GROUP BY Churn;

--7) High-Value Churners — Customers paying above-average monthly charges who churned.

SELECT id, MonthlyCharges, Contract, tenure
FROM traindb
WHERE Churn = 'Yes'
  AND MonthlyCharges > (SELECT AVG(MonthlyCharges) FROM traindb)
ORDER BY MonthlyCharges DESC;

--8) Churn Rate by Internet Service Type

SELECT InternetService,
       COUNT(*) AS total,
       SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
       CAST(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS churn_pct
FROM traindb
GROUP BY InternetService
ORDER BY churn_pct DESC;

--9) Top 10 Highest-Revenue Churned Customers (Revenue-at-Risk)

SELECT TOP 10
       id,
       Contract,
       tenure,
       MonthlyCharges,
       TotalCharges
FROM traindb
WHERE Churn = 'Yes'
ORDER BY MonthlyCharges DESC;


--10) Churn Rate by Tenure Bucket (Customer Lifecycle Analysis)

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '48+ months'
    END AS tenure_bucket,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    CAST(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS churn_pct
FROM traindb
GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '48+ months'
    END
ORDER BY churn_pct DESC;



--KEY TAKEAWAYS
--Churn is concentrated among month-to-month contracts and electronic check payers.
--Early-tenure customers (0–12 months) show the highest churn rate — an onboarding/loyalty signal.