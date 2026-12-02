-- confirm the conversion worked cleanly
select count(*) as Total_Rows from dbo.RetailCombined;
select count(*) as Failed_Dates from dbo.RetailCombined where InvoiceDate is NULL;
select count(*) as Failed_Prices from dbo.RetailCombined where Price is NULL;
