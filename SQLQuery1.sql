Create Database EcommerceCustomerAnalysis;


Select count(*) as Rows_Table1 from dbo.[Table 1];
Select count(*) as Rows_Table2 From dbo.[Table 2];

SELECT COUNT(*) AS Failed_IDs FROM dbo.[Table 1] where Customer_ID IS NULL;


SELECT
    Invoice, StockCode, Description, Quantity,

    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country
INTO dbo.RetailCombined
FROM dbo.[Table 1]

UNION ALL

SELECT
    Invoice, StockCode, Description, Quantity,
    COALESCE(
        TRY_CONVERT(datetime2, InvoiceDate, 120),
        TRY_CONVERT(datetime2, InvoiceDate, 105)
    ) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID, Country
FROM dbo.[Table 2];


SELECT COUNT(*) AS Total_ROWS FROM dbo.RetailCombined;
SELECT COUNT(*) AS Failed_dates FROM dbo.RetailCombined where InvoiceDate Is NUll;
SELECT COUNT(*) AS Failed_Prices FROM dbo.RetailCombined where Price IS NULL;

SELECT COUNT(*) AS Failed_IDs FROM dbo.RetailCombined where Customer_ID IS NULL;

SELECT COUNT(*) AS Negative_qty FROM dbo.RetailCombined where Quantity <=0;

SELECT * FROM dbo.RetailCombined where Price IS NULL;

SELECT COUNT(*) AS Missing_desc FROM dbo.RetailCombined where Description IS NULL;

SELECT * From dbo.RetailCombined;

Select Invoice, StockCode, Description , Quantity , InvoiceDate , Price , 
       Customer_ID , Country , COUNT(*) As ExactDupeCount
FROM dbo.RetailCombined
Group BY Invoice, StockCode, Description , Quantity , InvoiceDate , Price , 
       Customer_ID , Country 
HAVING COUNT(*) > 1;



With Deduped AS (
   SELECT * ,
         ROW_NUMBER() OVER (
                 PARTITION BY Invoice, StockCode, Description , Quantity , InvoiceDate , Price , Customer_ID , Country
                 ORDER BY (Select NULL)
        ) AS RowNum
    FROM dbo.RetailCombined
)

SELECT Invoice, StockCode, Description , Quantity , InvoiceDate , Price , 
       Customer_ID , Country
INTO dbo.RetailCleaned
FROM Deduped
WHERE RowNum = 1;

SELECT * FROM dbo.RetailCleaned;