/**
STEP 1 — Order Gap Calculation (WINDOW FUNCTIONS)
Goal: Time between consecutive orders per customer*/

  -- just practicing
SELECT 
  `Customer ID`,
  Country,
  SUM(TotalAmount) OVER (PARTITION BY `Customer ID`) AS AmountSpentPerCust
FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''


-- using lag to get difference in days
SELECT `Customer ID`,Invoice,InvoiceDate, julianday(InvoiceDate) - julianday(PriorDate ) AS OrderGap
FROM (
    SELECT 
        `Customer ID`,
        Invoice,
        MIN(DATE(InvoiceDate)) AS InvoiceDate,
        LAG(DATE(InvoiceDate)) OVER (PARTITION BY `Customer ID` ORDER BY InvoiceDate) AS PriorDate
    FROM retail2
    WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''
    GROUP BY `Customer ID`, Invoice
)
WHERE OrderGap IS NOT NULL
ORDER BY `Customer ID`,InvoiceDate


-- STEP 2 - Customer-Level Summary Table
SELECT 
    `Customer ID`,
    COUNT(DISTINCT(Invoice)) AS TotalOrders,
    ROUND(SUM(TotalAmount),2) AS TotalSpend,
    MIN(InvoiceDate) AS FirstOrder,
    MAX(InvoiceDate) AS LastOrder
FROM retail2
WHERE `Customer ID` IS NOT NULL AND `Customer ID` != ''
GROUP BY `Customer ID`
ORDER BY TotalSpend DESC




SELECT * FROM retail2














-- more robust and production ready version.
WITH invoice_level AS (
    SELECT
        `Customer ID`,
        Invoice,
        DATE(InvoiceDate) AS InvoiceDate
    FROM retail2
    WHERE `Customer ID` IS NOT NULL
      AND `Customer ID` != ''
    GROUP BY `Customer ID`, Invoice
),

invoice_gaps AS (
    SELECT
        `Customer ID`,
        Invoice,
        InvoiceDate,
        LAG(InvoiceDate) OVER (
            PARTITION BY `Customer ID`
            ORDER BY InvoiceDate
        ) AS PriorDate
    FROM invoice_level
)

SELECT
    `Customer ID`,
    Invoice,
    InvoiceDate,
    julianday(InvoiceDate) - julianday(PriorDate) AS OrderGap
FROM invoice_gaps
WHERE PriorDate IS NOT NULL
  AND (julianday(InvoiceDate) - julianday(PriorDate)) >= 2
ORDER BY InvoiceDate;