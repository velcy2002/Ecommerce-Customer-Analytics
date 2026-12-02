-- Deduplicate And Produce The Final Cleaned Table
with Deduped as(
	select *,
		ROW_NUMBER() over (
			Partition BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country 
			Order BY (select NULL)
		) as RowNum
	from dbo.RetailCombined
)
select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
into dbo.RetailCleaned
from Deduped
where RowNum = 1;