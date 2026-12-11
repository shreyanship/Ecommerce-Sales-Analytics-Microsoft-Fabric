df = spark.table("Bronze_Sales")
display(df)
-------------------------------------------------------------------------------------------

from pyspark.sql.functions import col

print("Total rows:", df.count())
print("Duplicate Order IDs:", df.count() - df.dropDuplicates(["Order_Id"]).count())

df.printSchema()
-------------------------------------------------------------------------------------------

df.select("Order_Date").show(10, False)

from pyspark.sql.functions import col, sum, when

df.select([
    sum(when(col(c).isNull(), 1).otherwise(0)).alias(c)
    for c in df.columns
]).show()
--------------------------------------------------------------------------------------------

from pyspark.sql.functions import col, to_date

silver_df = df.withColumn(
    "Order_Date",
    to_date(col("Order_Date"), "dd-MM-yyyy")
)

silver_df = silver_df.dropDuplicates(["Order_Id"])

silver_df.write.format("delta") \
    .mode("overwrite") \
    .saveAsTable("Silver_Sales")

print("Silver_Sales table created successfully!")
---------------------------------------------------------------------------------------------

silver_df = spark.table("Silver_Sales")

print("Silver rows:", silver_df.count())
silver_df.printSchema()
---------------------------------------------------------------------------------------------