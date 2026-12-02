-- Export The Data 
select * from dbo.RetailCleaned;

SELECT 
    Invoice,
    InvoiceDate,
    CONVERT(VARCHAR(23), InvoiceDate, 121) AS Correct_InvoiceDate
FROM dbo.RetailCleaned;