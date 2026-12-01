/*
=================================================================================================================
Store Procedure: Load Bronze layer (SOurce -> Bronze)
=================================================================================================================
Script Purpose:
	This store procedure loads data into the 'bronze' schema from external csv files.
	It performs the followinf actions:
	- Truncate the bronze tables before loading data.
	- Uses the 'BULK INSERT' command to load data from csv Files to bronze tables.

Parameters:
	None
	This store procedure does not accept any parameters or return any values.

Usage example:
	EXEC bronze.load_bronze;
*/

Create or alter procedure bronze.load_bronze as
begin
	declare @start_time DATETIME, @end_time DATETIME, @whole_start DATETIME, @whole_end DATETIME;
	begin try
		-- Full load
		set @whole_start = getdate();
		print '=============================';
		print 'Loading Data';
		print '=============================';

		print '------------------------------';
		print 'Loading tables from CRM data source';
		print '------------------------------';

		set @start_time = getdate();
		print '>> truncating table : bronze.crm_cust_info '
		truncate table bronze.crm_cust_info;
		print '>> loading data into : bronze.crm_cust_info '
		bulk insert bronze.crm_cust_info
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.crm_cust_info 
		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';

		-----------------
		set @start_time = getdate();
		print '>> truncating table : bronze.crm_prd_info'
		truncate table bronze.crm_prd_info;
		print '>> loading data into : bronze.crm_prd_info '
		bulk insert bronze.crm_prd_info
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.crm_prd_info

		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';
		---------------

		set @start_time = getdate();
		print '>> truncating table : bronze.crm_sales_details'
		truncate table bronze.crm_sales_details;
		print '>> loading data into : bronze.crm_sales_details'
		bulk insert bronze.crm_sales_details
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.crm_sales_details
		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';

		-------------

		print '------------------------------';
		print 'Loading tables from ERP data source';
		print '------------------------------';

		set @start_time = getdate();
		print '>> truncating table : bronze.erp_cust_az12'
		truncate table bronze.erp_cust_az12;
		print '>> loading data into : bronze.erp_cust_az12'
		bulk insert bronze.erp_cust_az12
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.erp_cust_az12;
		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';

		-----------
		set @start_time = getdate();
		print '>> truncating table : bronze.erp_loc_a101'
		truncate table bronze.erp_loc_a101;
		print '>> loading data into :bronze.erp_loc_a101'
		bulk insert bronze.erp_loc_a101
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.erp_loc_a101;
		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';

		--------------
		set @start_time = getdate();
		print '>> truncating table : bronze.erp_px_cat_g1v2'
		truncate table bronze.erp_px_cat_g1v2;
		print '>> loading data into : bronze.erp_px_cat_g1v2'
		bulk insert bronze.erp_px_cat_g1v2
		from 'C:\Users\anvia\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		with (
			firstrow = 2, -- data inserts starts from 2nd row of csv file
			fieldterminator = ',', --data seprator
			tablock -- locks the table when loading is happning
		);

		select count(*) from bronze.erp_px_cat_g1v2;
		set @end_time = getdate();
		print '>> Load Duration:' + CAST(DATEDIFF(second, @start_time, @end_time) as nvarchar) + ' seconds';

    print '--- Entire table load duration ----'
    set @whole_end = getdate();
	print '>> Load Duration:' + CAST(DATEDIFF(second, @whole_start, @whole_end) as nvarchar) + ' seconds';
	end try
	begin catch
		print '======================='
		print 'Error occured during loading bronze layer'
		print 'Error Message' + ERROR_MESSAGE();
		print 'Error Message' + CAST (ERROR_NUMBER() as NVARCHAR);
		print 'Error Message' + CAST (ERROR_STATE() as NVARCHAR);
		print '======================='
	end catch
end
