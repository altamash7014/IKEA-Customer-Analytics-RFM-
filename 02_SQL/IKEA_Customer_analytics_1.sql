CREATE DATABASE EcommerceCustomerAnalytics;
USE EcommerceCustomerAnalytics;

SELECT COUNT(*) AS count_2009_2010 FROM dbo.[online_retail_I];
SELECT COUNT(*) AS count_2010_2011 FROM dbo.[online_retail_II];

SELECT Invoice, StockCode, Description, Quantity,
COALESCE( TRY_CONVERT(DATETIME, InvoiceDate, 103),
	TRY_CONVERT(DATETIME, InvoiceDate, 120) ) AS InvoiceDate, 
	TRY_CONVERT(DECIMAL(10, 2), Price) AS Price, 
Customer_ID, Country 
INTO retail_combined FROM 
	( SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country 
	FROM [dbo].[online_retail_I] 
	UNION ALL 
	SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country 
	FROM [dbo].[online_retail_II] ) 
	AS combined_source;


	-- Verify total row count and check for conversion failures (NULLs) 
	SELECT COUNT(*) AS total_combined_rows FROM retail_combined;
	SELECT COUNT(*) AS failed_dates FROM retail_combined WHERE InvoiceDate IS NULL; 
	SELECT COUNT(*) AS failed_prices FROM retail_combined WHERE Price IS NULL;



	--1. Check missing Customer IDs
	SELECT COUNT(*) AS missing_customer_ids FROM retail_combined WHERE Customer_ID IS NULL;

	-- 2. Check negative or zero quantities (cancellations/returns) 
	SELECT COUNT(*) AS invalid_quantities FROM retail_combined 
	WHERE Quantity <= 0;
	
	-- 3. Check missing description
	SELECT COUNT(*) AS missing_descriptions FROM retail_combined WHERE Description IS NULL; 

	-- 4. Identify exact duplicate records
	SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
	COUNT(*) AS duplicate_count FROM retail_combined 
	GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
	HAVING COUNT(*) > 1;



	-- Remove duplicates and populate retail_cleaned table
	WITH CTE_Deduplicated AS 
		( SELECT *, ROW_NUMBER() OVER 
			( PARTITION BY Invoice, StockCode, Description, Quantity,
			InvoiceDate, Price, Customer_ID, Country ORDER BY InvoiceDate )
			AS row_num FROM retail_combined )
		SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country 
	INTO retail_cleaned FROM CTE_Deduplicated WHERE row_num = 1;




	SELECT * FROM retail_cleaned;