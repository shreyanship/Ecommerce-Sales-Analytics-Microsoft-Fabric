from datetime import datetime
from pyspark.sql import Row

log_data = [
    Row(
        Pipeline_Name="PL_Ecommerce_Data_Load",
        Status="Succeeded",
        Execution_Time=datetime.now()
    )
]

log_df = spark.createDataFrame(log_data)

log_df.write.format("delta") \
    .mode("append") \
    .saveAsTable("Pipeline_Log")

print("Pipeline log created successfully!")
--------------------------------------------------------------------------------------------------------------------------------------------

display(spark.table("Pipeline_Log"))
--------------------------------------------------------------------------------------------------------------------------------------------
