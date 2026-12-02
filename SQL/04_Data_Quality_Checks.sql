-- Check 1 - Missing Customer ID
select count(*) as Missing_CustomerID
from dbo.RetailCombined where Customer_ID is NULL;

-- Check 2 - Negative or Zero Qty
select count(*) as Negative_Qty
from dbo.RetailCombined where Quantity <= 0;

-- Check 3 - Missing Description
select count(*) as Missing_Description
from dbo.RetailCombined where Description is NULL;

-- Check 4 - Exact Duplicate Rows
select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
	count(*) as ExactDupeCount
from dbo.RetailCombined 
Group BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
Having count(*) > 1;