-- combine both years and convert types safely
select
	Invoice, StockCode, Description, Quantity,
	
	COALESCE(
		TRY_CONVERT(datetime2, InvoiceDate, 120),
		TRY_CONVERT(datetime2, InvoiceDate, 105)
	) as InvoiceDate,
	
	TRY_CONVERT(decimal(10,2), Price) as Price,
	Customer_ID, Country, '2009-2010' as SourceSheet
into dbo.RetailCombined
from dbo.[Year 2009-2010]

Union All

select
	Invoice, StockCode, Description, Quantity,
	COALESCE(
		TRY_CONVERT(datetime2, InvoiceDate, 120),
		TRY_CONVERT(datetime2, InvoiceDate, 105)
	) as InvoiceDate,
	TRY_CONVERT(decimal(10,2), Price) as Price,
	Customer_ID, Country, '2010-2011' as SourceSheet
from dbo.[Year 2010-2011];


