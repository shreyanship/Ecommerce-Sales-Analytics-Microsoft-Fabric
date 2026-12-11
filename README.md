# E-commerce Sales Analytics using Microsoft Fabric and Power BI

## Project Overview

This project demonstrates an end-to-end e-commerce sales analytics solution built using Microsoft Fabric and Power BI. It uses a dataset containing 5,000 sales records and 12 columns to explore sales performance, product categories, regional results, customer ratings, delivery times and payment methods.

The data is processed through Bronze, Silver and Gold layers using Medallion Architecture. The Gold layer is organised into a fact table and four dimension tables, which support an interactive Power BI report.

## Project Objectives

- Load e-commerce sales data into Microsoft Fabric.
- Organise data using Bronze, Silver and Gold layers.
- Clean and transform data using PySpark notebooks.
- Create fact and dimension tables for reporting.
- Validate data quality and totals using SQL.
- Build interactive Power BI reports.

## Tools and Technologies

| Tool | How it is used |
|---|---|
| Microsoft Fabric | Main platform for the data and analytics workflow |
| Fabric Data Pipeline | Organises data loading and notebook activities |
| Lakehouse | Stores raw, cleaned and transformed data |
| PySpark | Cleans and transforms data in Fabric notebooks |
| SQL | Checks data quality and validates totals |
| Power BI | Builds interactive reports and visualisations |

## Dataset

**Source file:** `Ecommerce_sales_analytics_5000_Cleaned.csv`

The dataset contains 5,000 records and 12 columns.

| Column | Description |
|---|---|
| `Order_Id` | Order identifier |
| `Order_Date` | Date the order was placed |
| `Customer_Id` | Customer identifier |
| `Product_Category` | Product category |
| `Region` | Sales region |
| `Quantity` | Number of products ordered |
| `Unit_Price` | Price per product |
| `Discount` | Discount applied |
| `Payment_Method` | Payment method used |
| `Delivery_Days` | Number of days taken for delivery |
| `Customer_Rating` | Customer rating |
| `Revenue` | Revenue recorded for the order |

## Architecture and Data Flow

The project follows Medallion Architecture:

1. **Source:** E-commerce sales CSV file.
2. **Ingestion:** The Microsoft Fabric pipeline `PL_Ecommerce_Data_Load` loads the CSV file into the Lakehouse `Files/Raw` location.
3. **Bronze:** The `NB_Bronze_Load` notebook processes the raw data and stores it in the Bronze table.
4. **Silver:** The `NB_Silver_Clean` notebook cleans and transforms the data, including converting `Order_Date` from string to date format.
5. **Gold:** The `NB_Gold_Transform` notebook creates the fact and dimension tables.
6. **Reporting:** Power BI uses the Gold model for interactive sales analysis.

### Architecture Diagram

Save your architecture image as `Architecture.png` in `01_Project_Documentation`.

![Microsoft Fabric Project Architecture](01_Project_Documentation/Architecture_Diagram.png)

## Gold Layer and Data Model

The Gold layer contains five tables:

| Table | Purpose |
|---|---|
| `Fact_Sales` | Stores sales records and measures |
| `Dim_Date` | Supports analysis by date |
| `Dim_Category` | Supports analysis by product category |
| `Dim_Region` | Supports analysis by region |
| `Dim_Payment` | Supports analysis by payment method |

A Star Schema was created with `Fact_Sales` at the centre and four dimension tables connected to it. The model uses four active one-to-many relationships with single-direction filtering.

## Power BI Report

The report contains four pages:

### 1. Executive Summary
- Total Revenue
- Total Orders
- Total Quantity Sold
- Average Customer Rating
- Monthly Revenue Trend
- Revenue by Category and Region

### 2. Product Analysis
- Revenue by Product Category
- Quantity Sold by Category
- Average Unit Price
- Discount Analysis

### 3. Regional Analysis
- Revenue by Region
- Orders by Region
- Regional Performance Comparison

### 4. Customer and Delivery Analysis
- Average Customer Rating
- Average Delivery Days
- Payment Method Distribution
- Customer Satisfaction Trends

### Dashboard Screenshots

Save screenshots of your actual report in `03_Dashboard_Screenshots` using these filenames:

- `01_Executive_Summary.png`
- `02_Product_Analysis.png`
- `03_Regional_Analysis.png`
- `04_Customer_Delivery_Analysis.png`

To display a screenshot in this README, use:

```markdown
## Power BI Dashboard Screenshots

### 1. Executive Summary
![Executive Summary](03_Dashboard_Screenshots/Page_1_Executive_Summary.png)

### 2. Product Analysis
![Product Analysis](03_Dashboard_Screenshots/Page_2_Product_Analysis.png)

### 3. Regional Analysis
![Regional Analysis](03_Dashboard_Screenshots/Page_3_Regional_Analysis.png)

### 4. Customer and Delivery Analysis
![Customer and Delivery Analysis](03_Dashboard_Screenshots/Page_4_Customer_Delivery_Analysis_Selected.png)
```

## Data Validation

SQL validation queries are provided in [`02_SQL_Queries/SQL_Validation_Queries.sql`](02_SQL_Queries/SQL_Validation_Queries.sql).

The queries cover record counts, column counts, duplicate Order IDs, NULL values, revenue and quantity totals, Gold table counts, fact-to-dimension matching, Silver-to-Gold reconciliation and Power BI KPI checks.

### Validation Checks Recorded So Far

| Check | Result |
|---|---:|
| Silver records | 5,000 |
| Silver columns | 12 |
| Duplicate Silver `Order_Id` values | 0 |
| Gold tables created | 5 |
| Active Star Schema relationships | 4 |

Add the actual results for NULL checks and revenue/quantity reconciliation after running the queries in the Fabric SQL analytics endpoint. Only include results you have verified.

## Challenges and Learning

During development, I worked through issues including notebook availability, a Delta Lake schema conflict involving `Order_Date`, and Fabric capacity throttling. I also created and checked the relationships between the fact and dimension tables.

This project provided practical experience in:

- Microsoft Fabric Lakehouse and Data Pipelines.
- Medallion Architecture.
- PySpark data cleaning and transformation.
- SQL data validation.
- Fact and dimension modelling.
- Star Schema relationships.
- Power BI report development and testing.

## Repository Structure

```text
Ecommerce-Sales-Analytics-Fabric-Project/
│
├── 01_Project_Documentation/
│   ├── Project_Documentation.docx
│   └── Architecture.png
│
├── 02_SQL_Queries/
│   └── SQL_Validation_Queries.sql
│
├── 03_Dashboard_Screenshots/
│   ├── 01_Executive_Summary.png
│   ├── 02_Product_Analysis.png
│   ├── 03_Regional_Analysis.png
│   └── 04_Customer_Delivery_Analysis.png
│
└── README.md
```

## Conclusion

This project shows how e-commerce sales data can be loaded, cleaned, transformed, validated and presented as interactive business reports using Microsoft Fabric and Power BI. It demonstrates practical skills in data engineering, SQL validation, data modelling and business intelligence reporting.
