/*
PROJECT: E-commerce Sales Analytics using Microsoft Fabric
FILE: SQL_Validation_Queries.sql

PURPOSE
-------
SQL queries used to validate the Silver and Gold tables in the
Microsoft Fabric Lakehouse SQL analytics endpoint.

IMPORTANT
---------
1. Run these queries against the SQL analytics endpoint for your Lakehouse.
2. The examples use the dbo schema and the table/column names from this project.
3. If your SQL endpoint displays a different schema or spelling, update the names.
4. Record the actual query outputs in your project documentation.
5. Do not treat expected checks as actual results until you have run the queries.

Known project details:
- Silver table: dbo.silver_sales
- Gold tables: dbo.Fact_Sales, dbo.Dim_Date, dbo.Dim_Category,
               dbo.Dim_Region, dbo.Dim_Payment
- Silver layer previously checked: 5,000 rows, 12 columns, 0 duplicate Order_Id values.
*/


/* ============================================================
   1. SILVER LAYER - TOTAL RECORD COUNT
   Purpose: Confirm the number of cleaned sales records.
   Expected check: 5,000 rows, based on the earlier project check.
   ============================================================ */

SELECT COUNT(*) AS Silver_Total_Records
FROM dbo.silver_sales;

/* Silver_Total_Records
5000 */

/* ============================================================
   2. SILVER LAYER - COLUMN COUNT
   Purpose: Check that the Silver table contains the expected
            12 columns.
   ============================================================ */

SELECT COUNT(*) AS Silver_Column_Count
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'dbo'
  AND TABLE_NAME = 'silver_sales';

/* Silver_Column_Count
12 */

/* ============================================================
   3. SILVER LAYER - DUPLICATE ORDER IDs
   Purpose: Find Order_Id values that appear more than once.
   Expected check: No rows returned if there are no duplicates.
   Earlier project check: 0 duplicate Order_Id values.
   ============================================================ */

SELECT
    Order_Id,
    COUNT(*) AS Duplicate_Count
FROM dbo.silver_sales
GROUP BY Order_Id
HAVING COUNT(*) > 1;

/* NO DATA */

/* ============================================================
   4. SILVER LAYER - NULL VALUE CHECK
   Purpose: Count missing values in important columns.
   Note: This checks selected key and reporting columns.
   ============================================================ */

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Order_Id IS NULL THEN 1 ELSE 0 END) AS Null_Order_Id,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Null_Order_Date,
    SUM(CASE WHEN Customer_Id IS NULL THEN 1 ELSE 0 END) AS Null_Customer_Id,
    SUM(CASE WHEN Product_Category IS NULL THEN 1 ELSE 0 END) AS Null_Product_Category,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS Null_Region,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS Null_Quantity,
    SUM(CASE WHEN Unit_Price IS NULL THEN 1 ELSE 0 END) AS Null_Unit_Price,
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS Null_Revenue
FROM dbo.silver_sales;

/* Total_Records	Null_Order_Id	Null_Order_Date	Null_Customer_Id	Null_Product_Category	Null_Region	Null_Quantity	Null_Unit_Price	Null_Revenue
      5000	              0	                0	            0	                   0	             0	          0	               0	          0      */

/* ============================================================
   5. SILVER LAYER - SALES SUMMARY
   Purpose: Calculate key sales measures from the Silver table.
   Use these results when reconciling the Gold fact table.
   ============================================================ */

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Order_Id) AS Distinct_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Revenue) AS Total_Revenue,
    AVG(CAST(Customer_Rating AS FLOAT)) AS Average_Customer_Rating,
    AVG(CAST(Delivery_Days AS FLOAT)) AS Average_Delivery_Days
FROM dbo.silver_sales;

/* Total_Records	Distinct_Orders	Total_Quantity	Total_Revenue	Average_Customer_Rating	Average_Delivery_Days
      5000	              5000	        20224	   5109775.74000001	         2.97398	           6.1188            */

/* ============================================================
   6. GOLD LAYER - FACT AND DIMENSION TABLE ROW COUNTS
   Purpose: Confirm that all five Gold tables contain data.
   ============================================================ */

SELECT 'Fact_Sales' AS Table_Name, COUNT(*) AS Total_Rows
FROM dbo.Fact_Sales
UNION ALL
SELECT 'Dim_Date', COUNT(*) FROM dbo.Dim_Date
UNION ALL
SELECT 'Dim_Category', COUNT(*) FROM dbo.Dim_Category
UNION ALL
SELECT 'Dim_Region', COUNT(*) FROM dbo.Dim_Region
UNION ALL
SELECT 'Dim_Payment', COUNT(*) FROM dbo.Dim_Payment;

/* Total_Records	Distinct_Orders	Total_Quantity	Total_Revenue	Average_Customer_Rating	Average_Delivery_Days
       5000	              5000	         20224	   5109775.74000001	         2.97398	          6.1188           */

/* ============================================================
   7. GOLD LAYER - FACT SALES SUMMARY
   Purpose: Calculate the same key measures from Fact_Sales.
   Compare these results with Query 5.
   ============================================================ */

SELECT
    COUNT(*) AS Fact_Total_Records,
    COUNT(DISTINCT Order_Id) AS Fact_Distinct_Orders,
    SUM(Quantity) AS Fact_Total_Quantity,
    SUM(Revenue) AS Fact_Total_Revenue,
    AVG(CAST(Customer_Rating AS FLOAT)) AS Fact_Average_Customer_Rating,
    AVG(CAST(Delivery_Days AS FLOAT)) AS Fact_Average_Delivery_Days
FROM dbo.Fact_Sales;

/* Fact_Total_Records	Fact_Distinct_Orders	Fact_Total_Quantity	Fact_Total_Revenue	Fact_Average_Customer_Rating	Fact_Average_Delivery_Days
         5000	                5000	              20224	         5109775.74000001	          2.97398	                      6.1188             */

/* ============================================================
   8. GOLD LAYER - DISTINCT CATEGORY CHECK
   Purpose: Compare the categories in Silver and the category
            dimension.
   ============================================================ */

SELECT DISTINCT Product_Category
FROM dbo.silver_sales
ORDER BY Product_Category;

/* Product_Category
       Beauty
	  Clothing
	 Electronics
	    Home        */

SELECT Product_Category
FROM dbo.Dim_Category
ORDER BY Product_Category;

/* Product_Category
       Beauty
	  Clothing
	 Electronics
	    Home        */

/* ============================================================
   9. GOLD LAYER - DISTINCT REGION CHECK
   Purpose: Compare regions in Silver and the region dimension.
   ============================================================ */

SELECT DISTINCT Region
FROM dbo.silver_sales
ORDER BY Region;

/* Region
    East
   North
   South
    West  */

SELECT Region
FROM dbo.Dim_Region
ORDER BY Region;

/* Region
    East
   North
   South
    West  */

/* ============================================================
   10. GOLD LAYER - DISTINCT PAYMENT METHOD CHECK
   Purpose: Compare payment methods in Silver and the payment
            dimension.
   ============================================================ */

SELECT DISTINCT Payment_Method
FROM dbo.silver_sales
ORDER BY Payment_Method;

/* Payment_Method
        COD
        Card
       Wallet     */

SELECT Payment_Method
FROM dbo.Dim_Payment
ORDER BY Payment_Method;

/* Payment_Method
        COD
        Card
       Wallet     */

/* ============================================================
   11. GOLD LAYER - FACT TABLE DUPLICATE ORDER CHECK
   Purpose: Check whether Order_Id appears more than once in
            Fact_Sales. Use this check if the project expects
            one fact row per order.
   ============================================================ */

SELECT
    Order_Id,
    COUNT(*) AS Duplicate_Count
FROM dbo.Fact_Sales
GROUP BY Order_Id
HAVING COUNT(*) > 1;

/* NO DATA */

/* ============================================================
   12. GOLD LAYER - FACT TO CATEGORY DIMENSION CHECK
   Purpose: Find fact rows whose category has no matching
            category in Dim_Category.
   Expected check: No rows returned.
   ============================================================ */

SELECT DISTINCT f.Product_Category
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Category AS d
    ON f.Product_Category = d.Product_Category
WHERE d.Product_Category IS NULL;

/* NO DATA */

/* ============================================================
   13. GOLD LAYER - FACT TO REGION DIMENSION CHECK
   Purpose: Find fact rows whose region has no matching
            region in Dim_Region.
   Expected check: No rows returned.
   ============================================================ */

SELECT DISTINCT f.Region
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Region AS d
    ON f.Region = d.Region
WHERE d.Region IS NULL;

/* NO DATA */

/* ============================================================
   14. GOLD LAYER - FACT TO PAYMENT DIMENSION CHECK
   Purpose: Find fact rows whose payment method has no matching
            value in Dim_Payment.
   Expected check: No rows returned.
   ============================================================ */

SELECT DISTINCT f.Payment_Method
FROM dbo.Fact_Sales AS f
LEFT JOIN dbo.Dim_Payment AS d
    ON f.Payment_Method = d.Payment_Method
WHERE d.Payment_Method IS NULL;

/* NO DATA */

/* ============================================================
   15. SILVER VS GOLD - REVENUE AND QUANTITY RECONCILIATION
   Purpose: Compare key totals between Silver and Fact_Sales.
   The totals should match if both tables contain the same
   sales records and use the same calculation logic.
   ============================================================ */

SELECT
    'Silver' AS Data_Layer,
    COUNT(*) AS Total_Records,
    SUM(Quantity) AS Total_Quantity,
    SUM(Revenue) AS Total_Revenue
FROM dbo.silver_sales

UNION ALL

SELECT
    'Gold Fact' AS Data_Layer,
    COUNT(*) AS Total_Records,
    SUM(Quantity) AS Total_Quantity,
    SUM(Revenue) AS Total_Revenue
FROM dbo.Fact_Sales;

/* Data_Layer	Total_Records	Total_Quantity	Total_Revenue
     Silver	        5000	        20224	   5109775.74000001
   Gold Fact	    5000	        20224	   5109775.74000001  */

/* ============================================================
   16. DATE DIMENSION - DATE COVERAGE CHECK
   Purpose: Review the earliest and latest dates in the
            Silver sales data and the date dimension.
   ============================================================ */

SELECT
    MIN(Order_Date) AS Earliest_Silver_Order_Date,
    MAX(Order_Date) AS Latest_Silver_Order_Date
FROM dbo.silver_sales;

/* Earliest_Silver_Order_Date	Latest_Silver_Order_Date
          2022-01-01	               2035-09-09         */

SELECT
    MIN([Date]) AS Earliest_Dimension_Date,
    MAX([Date]) AS Latest_Dimension_Date
FROM dbo.Dim_Date;

/* Earliest_Silver_Order_Date	Latest_Silver_Order_Date
          2022-01-01	               2035-09-09         */

/* ============================================================
   17. POWER BI RECONCILIATION
   Purpose: Use the Gold fact table totals as a reference when
            checking the Power BI KPI cards.
   Compare the returned values with the published report.
   ============================================================ */

SELECT
    SUM(Revenue) AS PowerBI_Reference_Total_Revenue,
    COUNT(DISTINCT Order_Id) AS PowerBI_Reference_Total_Orders,
    SUM(Quantity) AS PowerBI_Reference_Total_Quantity,
    AVG(CAST(Customer_Rating AS FLOAT)) AS PowerBI_Reference_Average_Rating,
    AVG(CAST(Delivery_Days AS FLOAT)) AS PowerBI_Reference_Average_Delivery_Days
FROM dbo.Fact_Sales;

/* PowerBI_Reference_Total_Revenue	PowerBI_Reference_Total_Orders	PowerBI_Reference_Total_Quantity	PowerBI_Reference_Average_Rating	PowerBI_Reference_Average_Delivery_Days
         5109775.74000001	                    5000	                         20224	                             2.97398	                            6.1188                   */

/* ============================================================
   VALIDATION RESULTS - COMPLETE AFTER RUNNING THE QUERIES
   ============================================================

   Silver total records:              5,000 (previously checked)
   Silver column count:               12 (previously checked)
   Duplicate Silver Order_Id values:  0 (previously checked)
   Gold tables created:               5
   Active Star Schema relationships:  4

   Add the actual results for:
   - NULL checks
   - Silver and Gold revenue totals
   - Silver and Gold quantity totals
   - Fact table row count
   - Dimension table row counts
   - Power BI KPI reconciliation

   Do not enter assumed values. Copy the results returned by
   your Fabric SQL analytics endpoint.
*/
