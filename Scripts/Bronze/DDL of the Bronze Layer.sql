/*
======================================
DDL Script: Create a Bronze Layer
======================================
Script Purpose: this scripts create the Bronze_Layer schema, and dropping the existing table if they already exists.
Run this script to re-define the DDL structure of 'bronze' tables.
======================================
*/


IF OBJECT_ID('Bronze_layer.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE Bronze_layer.crm_cust_info;

CREATE TABLE Bronze_layer.crm_cust_info(

    cst_id INT,
    cst_key varchar (50),
    cst_firstname varchar (50),
    cst_lastname varchar (50),
    cst_material_status varchar(50),
    cst_gndr varchar(50),
    cst_create_date Date
);


IF OBJECT_ID('Bronze_layer.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE Bronze_layer.crm_prd_info;
CREATE TABLE Bronze_layer.crm_prd_info (
     prd_id INT PRIMARY KEY,
     prd_key varchar (50),
     prd_nm varchar (50),
     prd_cost INT,
     prd_line varchar(50),
     prd_start_dt Date,
     prd_end_dt Date

);

IF OBJECT_ID('Bronze_Layer.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE Bronze_Layer.crm_sales_details;

CREATE TABLE Bronze_Layer.crm_sales_details (
    sls_ord_num varchar (50),
    sls_prd_key varchar (50),
    sls_cust_id INT,
    sls_order_dt INT,
    sls_ship_dt INT,
    sls_due_dt INT,
    sls_sales INT,
    sls_quantity INT,
    sls_price INT
);

SELECT *
FROM Bronze_Layer.crm_sales_details;


SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'crm_sales_details';

IF OBJECT_ID('Bronze_Layer.erp_CUST_AZ12', 'U') IS NOT NULL
    DROP TABLE Bronze_Layer.erp_CUST_AZ12;

Create TABLE Bronze_Layer.erp_CUST_AZ12 (
CID Varchar(50) Primary KEY,
BDATE DATE,
GEN Varchar(50),

);


IF OBJECT_ID('Bronze_Layer.erp_LOC_A101', 'U') IS NOT NULL
    DROP TABLE Bronze_Layer.erp_LOC_A101;
CREATE TABLE Bronze_Layer.erp_LOC_A101(
CID Varchar (50) PRIMARY KEY,
CNTRY varchar (50)

);


IF OBJECT_ID('Bronze_Layer.erp_PX_CAT_G1V2', 'U') IS NOT NULL
    DROP TABLE Bronze_Layer.erp_PX_CAT_G1V2;
CREATE TABLE Bronze_Layer.erp_PX_CAT_G1V2(

    ID VARCHAR(50) PRIMARY KEY,
    CAT VARCHAR(50),
    SUBCAT VARCHAR(50),
    MAINTENANCE VARCHAR(50)
);

USE Datawarehouse_project;
GO


