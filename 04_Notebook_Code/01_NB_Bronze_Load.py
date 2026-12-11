df = spark.read.format("csv") \
    .option("header", "true") \
    .option("inferSchema", "true") \
    .load("Files/Ecommerce_sales_analytics_5000_Cleaned.csv")

display(df)
------------------------------------------------------------------------------

df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Bronze_Sales")

print("Bronze_Sales table created successfully!")
------------------------------------------------------------------------------

spark.sql("SHOW TABLES").show(truncate=False)
------------------------------------------------------------------------------

df = spark.table("Bronze_Sales")
display(df)
------------------------------------------------------------------------------