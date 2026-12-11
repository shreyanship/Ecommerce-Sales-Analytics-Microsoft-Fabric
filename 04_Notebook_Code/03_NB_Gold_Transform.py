df = spark.table("Silver_Sales")
display(df)
------------------------------------------------------------------------------------------------------------------------------------------

silver_df = spark.table("Silver_Sales")

print("Silver table row count:", silver_df.count())
print("Column count:", len(silver_df.columns))

display(silver_df)
------------------------------------------------------------------------------------------------------------------------------------------

silver_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Fact_Sales")

print("Fact_Sales created successfully!")
------------------------------------------------------------------------------------------------------------------------------------------

fact_df = spark.table("Fact_Sales")

print("Fact Sales rows:", fact_df.count())
display(fact_df)
------------------------------------------------------------------------------------------------------------------------------------------

from pyspark.sql.functions import col

product_df = silver_df.select(
    "Product_Category"
).distinct()

product_df = product_df.orderBy("Product_Category")

product_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Dim_Product")

print("Dim_Product created successfully!")
-----------------------------------------------------------------------------------------------------------------------------------------

product_df = spark.table("Dim_Product")
display(product_df)

print("Product categories:", product_df.count())
-----------------------------------------------------------------------------------------------------------------------------------------

region_df = silver_df.select(
    "Region"
).distinct()

region_df = region_df.orderBy("Region")

region_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Dim_Region")

print("Dim_Region created successfully!")
------------------------------------------------------------------------------------------------------------------------------------------

region_df = spark.table("Dim_Region")

display(region_df)

print("Total regions:", region_df.count())
------------------------------------------------------------------------------------------------------------------------------------------

from pyspark.sql.functions import (
    col, year, month, dayofmonth,
    quarter, date_format, dayofweek
)

date_df = silver_df.select("Order_Date").distinct()

date_df = date_df \
    .withColumn("Year", year(col("Order_Date"))) \
    .withColumn("Month_Number", month(col("Order_Date"))) \
    .withColumn("Month_Name", date_format(col("Order_Date"), "MMMM")) \
    .withColumn("Quarter", quarter(col("Order_Date"))) \
    .withColumn("Day", dayofmonth(col("Order_Date"))) \
    .withColumn("Day_Name", date_format(col("Order_Date"), "EEEE"))

date_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Dim_Date")

print("Dim_Date created successfully!")
------------------------------------------------------------------------------------------------------------------------------------------

date_df = spark.table("Dim_Date")

print("Total dates:", date_df.count())
display(date_df.orderBy("Order_Date"))
------------------------------------------------------------------------------------------------------------------------------------------

tables = [
    "Fact_Sales",
    "Dim_Product",
    "Dim_Region",
    "Dim_Date"
]

for table in tables:
    result = spark.table(table)
    print(table, ":", result.count(), "rows")
------------------------------------------------------------------------------------------------------------------------------------------

tables = [
    "Fact_Sales",
    "Dim_Product",
    "Dim_Region",
    "Dim_Date"
]

for table in tables:
    result = spark.table(table)
    print(table, ":", result.count(), "rows")
------------------------------------------------------------------------------------------------------------------------------------------

df = spark.table("Silver_Sales")

display(df)

df.printSchema()
------------------------------------------------------------------------------------------------------------------------------------------

from pyspark.sql import functions as F

# Read Silver table
df = spark.table("Silver_Sales")

# Convert Order_Date into a proper Date type
df = df.withColumn(
    "Order_Date",
    F.coalesce(
        F.to_date("Order_Date"),
        F.to_date("Order_Date", "dd/MM/yyyy"),
        F.to_date("Order_Date", "MM/dd/yyyy")
    )
)

# Create Fact_Sales
Fact_Sales = df.select(
    "Order_Id",
    "Order_Date",
    "Customer_Id",
    "Product_Category",
    "Region",
    "Quantity",
    "Unit_Price",
    "Discount",
    "Payment_Method",
    "Delivery_Days",
    "Customer_Rating",
    "Revenue"
)

# Create Dim_Category
Dim_Category = (
    df.select("Product_Category")
      .distinct()
      .filter(F.col("Product_Category").isNotNull())
)

# Create Dim_Region
Dim_Region = (
    df.select("Region")
      .distinct()
      .filter(F.col("Region").isNotNull())
)

# Create Dim_Payment
Dim_Payment = (
    df.select("Payment_Method")
      .distinct()
      .filter(F.col("Payment_Method").isNotNull())
)

# Create Dim_Date
date_range = df.agg(
    F.min("Order_Date").alias("min_date"),
    F.max("Order_Date").alias("max_date")
).first()

Dim_Date = (
    spark.range(1)
    .select(
        F.explode(
            F.sequence(
                F.lit(date_range["min_date"]),
                F.lit(date_range["max_date"]),
                F.expr("INTERVAL 1 DAY")
            )
        ).alias("Date")
    )
    .withColumn("Year", F.year("Date"))
    .withColumn("Month", F.month("Date"))
    .withColumn("Month_Name", F.date_format("Date", "MMMM"))
    .withColumn("Quarter", F.quarter("Date"))
    .withColumn("Day", F.dayofmonth("Date"))
)

# Save all Gold tables
Fact_Sales.write.format("delta").mode("overwrite").option("overwriteSchema", "true").saveAsTable("Fact_Sales")

Dim_Date.write.format("delta").mode("overwrite").option("overwriteSchema", "true").saveAsTable("Dim_Date")

Dim_Category.write.format("delta").mode("overwrite").option("overwriteSchema", "true").saveAsTable("Dim_Category")

Dim_Region.write.format("delta").mode("overwrite").option("overwriteSchema", "true").saveAsTable("Dim_Region")

Dim_Payment.write.format("delta").mode("overwrite").option("overwriteSchema", "true").saveAsTable("Dim_Payment")

print("Gold layer tables created successfully!")
------------------------------------------------------------------------------------------------------------------------------------------

display(spark.table("Fact_Sales"))
display(spark.table("Dim_Date"))
display(spark.table("Dim_Category"))
display(spark.table("Dim_Region"))
display(spark.table("Dim_Payment"))
------------------------------------------------------------------------------------------------------------------------------------------
