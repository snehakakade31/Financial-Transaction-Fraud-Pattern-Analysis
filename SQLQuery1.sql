CREATE TABLE Transactions
(
    User_ID BIGINT,
    Card_ID BIGINT,
    Year INT,
    Month INT,
    Day INT,
    Transaction_Time TIME,
    Amount DECIMAL(12,2),
    Use_Chip VARCHAR(30),
    Merchant_ID BIGINT,
    Merchant_City VARCHAR(100),
    Merchant_State VARCHAR(100),
    Zip VARCHAR(20),
    MCC INT,
    Errors VARCHAR(200),
    Is_Fraud VARCHAR(5),
    Transaction_Date DATE,
    Transaction_DateTime DATETIME2,
    Amount_Category VARCHAR(20)
);


SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'Transactions';


EXEC sp_help 'Transactions';


USE Financial_Transaction_Analysis;
GO

ALTER TABLE Transactions
ADD
    Day_Name VARCHAR(15),
    Amount_Type VARCHAR(20);

    SELECT TOP 10 *
FROM Transactions;


SELECT
    SUM(CASE WHEN Merchant_State IS NULL THEN 1 ELSE 0 END) AS Missing_Merchant_State,
    SUM(CASE WHEN Zip IS NULL THEN 1 ELSE 0 END) AS Missing_Zip,
    SUM(CASE WHEN Errors IS NULL THEN 1 ELSE 0 END) AS Missing_Errors
FROM Transactions;


SELECT COUNT(*) AS Total_Transactions
FROM Transactions;


SELECT
    Is_Fraud,
    COUNT(*) AS Total_Transactions
FROM Transactions
GROUP BY Is_Fraud;

SELECT
    Is_Fraud,
    COUNT(*) AS Total_Transactions,
    CAST(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Transactions)
        AS DECIMAL(10,4)
    ) AS Percentage
FROM Transactions
GROUP BY Is_Fraud;


SELECT
    Is_Fraud,
    SUM(Amount) AS Total_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions
GROUP BY Is_Fraud;

SELECT
    MIN(Amount) AS Minimum_Amount,
    MAX(Amount) AS Maximum_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions;

 

 SELECT
    COUNT(*) AS Total_Fraud_Transactions,
    SUM(Amount) AS Total_Fraud_Amount,
    AVG(Amount) AS Average_Fraud_Amount,
    MIN(Amount) AS Minimum_Fraud_Amount,
    MAX(Amount) AS Maximum_Fraud_Amount
FROM Transactions
WHERE Is_Fraud = 'Yes';

SELECT
    Month,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions
GROUP BY Month
ORDER BY Month;


SELECT
    Month,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY Month
ORDER BY Fraud_Rate DESC;



SELECT
    Year,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions
GROUP BY Year
ORDER BY Year;



SELECT
    Year,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'No' THEN 1
        ELSE 0
    END) AS Non_Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY Year
ORDER BY Fraud_Rate DESC;

SELECT
    Day_Name,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount
FROM Transactions
GROUP BY Day_Name
ORDER BY
    CASE Day_Name
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;

       

       SELECT
    Day_Name,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY Day_Name
ORDER BY Fraud_Rate DESC;


SELECT
    Use_Chip,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Amount,
    AVG(Amount) AS Average_Amount
FROM Transactions
GROUP BY Use_Chip
ORDER BY Total_Transactions DESC;



SELECT
    Use_Chip,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY Use_Chip
ORDER BY Fraud_Rate DESC;



SELECT
    Amount_Category,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate,

    AVG(Amount) AS Average_Amount

FROM Transactions
GROUP BY Amount_Category
ORDER BY Fraud_Rate DESC;


SELECT
    Merchant_State,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
WHERE Merchant_State IS NOT NULL
GROUP BY Merchant_State
HAVING COUNT(*) >= 10000
ORDER BY Fraud_Rate DESC;



SELECT TOP 20
    Merchant_City,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY Merchant_City
HAVING COUNT(*) >= 1000
ORDER BY Fraud_Rate DESC;

  

  SELECT TOP 20
    MCC,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY MCC
HAVING COUNT(*) >= 10000
ORDER BY Fraud_Rate DESC;




SELECT
    CASE
        WHEN Errors IS NULL THEN 'No Error Recorded'
        ELSE 'Error Recorded'
    END AS Error_Status,

    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
GROUP BY
    CASE
        WHEN Errors IS NULL THEN 'No Error Recorded'
        ELSE 'Error Recorded'
    END;





SELECT
    Errors,
    COUNT(*) AS Total_Transactions,

    SUM(CASE
        WHEN Is_Fraud = 'Yes' THEN 1
        ELSE 0
    END) AS Fraud_Transactions,

    CAST(
        SUM(CASE
            WHEN Is_Fraud = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,4)
    ) AS Fraud_Rate

FROM Transactions
WHERE Errors IS NOT NULL
GROUP BY Errors
ORDER BY Fraud_Rate DESC;





















