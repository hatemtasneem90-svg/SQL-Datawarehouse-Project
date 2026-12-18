/*
=========================================================
Stored Procedure: Load Bronze Layer (source -> Bronze )

Script purpose:
This stored procedure loads data into the 'bronze schema' from external CSV file.

It performs the following actions:
     Truncate the tables before loading the data.
     Uses the Bulk Insert to load data from the CSV files into the Bronze layer Tables.

Parameters:
     None.
     this procedure doesnot receive any paramter, or return any value.

Usage example:
     EXEC Bronze_Layer.load_Bronze;
*/




CREATE OR ALTER PROCEDURE Bronze_Layer.load_Bronze AS
BEGIN
    DECLARE @start_time DATETIME,
            @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    SET @batch_start_time = GETDATE();
Begin TRY
    print '==============================================='
    Print 'LOADING DATA INTO BRONZE LAYER TABLES...';
    print '==============================================='

    Print '-----------------------------------------------'
    Print ' The CRM Tables are being loaded...';
    Print '-----------------------------------------------'
    SET @start_time = GETDATE();
    Print '>> Truncating Bronze_Layer.crm_cust_info...'
    TRUNCATE TABLE Bronze_Layer.crm_cust_info;
    Print '>> Loading Bronze_Layer.crm_cust_info...'
    BULK INSERT Bronze_Layer.crm_cust_info
    FROM '/var/opt/mssql/data/cust_info.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );

    SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'


    TRUNCATE TABLE Bronze_Layer.crm_prd_info;
    Print '>> Loading Bronze_Layer.crm_prd_info...'
    BULK INSERT Bronze_Layer.crm_prd_info
    FROM '/var/opt/mssql/data/prd_info.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );
    
    SELECT COUNT(*) FROM Bronze_Layer.crm_prd_info;
     SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'

    Print '>> Truncating Bronze_Layer.crm_sales_details...'
    TRUNCATE TABLE Bronze_Layer.crm_sales_details;
    print '>> Loading Bronze_Layer.crm_sales_details...'
    BULK INSERT Bronze_Layer.crm_sales_details
    FROM '/var/opt/mssql/data/sales_details.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );
    
    SELECT COUNT(*) FROM Bronze_Layer.crm_sales_details;
     SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'




    Print '-----------------------------------------------'
    Print ' The ERP Tables are being loaded...';
    Print '-----------------------------------------------'


    Print '>> Truncating Bronze_Layer.erp_CUST_AZ12...'
    TRUNCATE TABLE Bronze_Layer.erp_CUST_AZ12;
    Print '>> Loading Bronze_Layer.erp_CUST_AZ12...'
    BULK INSERT Bronze_Layer.erp_CUST_AZ12
    FROM '/var/opt/mssql/data/CUST_AZ12.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );
    
    SELECT COUNT(*) FROM Bronze_Layer.erp_CUST_AZ12;
     SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'

  
    Print '>> Truncating Bronze_Layer.erp_LOC_A101...'
    TRUNCATE TABLE Bronze_Layer.erp_LOC_A101;
    Print '>> Loading Bronze_Layer.erp_LOC_A101...'
    BULK INSERT Bronze_Layer.erp_LOC_A101
    FROM '/var/opt/mssql/data/LOC_A101.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );
    
    SELECT COUNT(*) FROM Bronze_Layer.erp_LOC_A101;
     SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'

 
    Print '>> Truncating Bronze_Layer.erp_PX_CAT_G1V2...'
    TRUNCATE TABLE Bronze_Layer.erp_PX_CAT_G1V2;
    Print '>> Loading Bronze_Layer.erp_PX_CAT_G1V2...'
    BULK INSERT Bronze_Layer.erp_PX_CAT_G1V2
    FROM '/var/opt/mssql/data/PX_CAT_G1V2.csv'
    WITH (
        FIRSTROW = 2,
        FIELDTERMINATOR = ',',
        TABLOCK
    );
    
    SELECT COUNT(*) FROM Bronze_Layer.erp_PX_CAT_G1V2;
     SET @end_time = GETDATE();
    Print '>> Load Duration: ' +  CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds ';
    Print '----------------------------------------------------------------------------'
    SET @end_time = GETDATE();
    SET @batch_end_time = GETDATE();
    Print '>> Total Load Duration: ' +  CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' Seconds, Completed';
    Print '----------------------------------------------------------------------------'
    END TRY
    BEGIN CATCH
         PRINT '============='
         PRINT 'ERROR OCCURRED During loading Bronze Layer'
         Print 'Error message: ' + ERROR_MESSAGE();
         Print 'Error message: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
         Print 'Error message: ' + CAST (Error_STATE() AS NVARCHAR);
         Print '============='
         Print ''
    END CATCH
END;
GO

EXEC Bronze_Layer.load_Bronze;
GO



