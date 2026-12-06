# Databricks notebook source
# pyright: reportUndefinedVariable=false
# Builds a small summary table from Databricks' built-in sample data.


catalog = dbutils.widgets.get("catalog")
schema = dbutils.widgets.get("schema")


spark.sql(f"""
    CREATE OR REPLACE TABLE `{catalog}`.`{schema}`.trip_summary AS
    SELECT
        pickup_zip,
        COUNT(*)                     AS trips,
        ROUND(AVG(fare_amount), 2)   AS avg_fare,
        ROUND(AVG(trip_distance), 2) AS avg_distance
    FROM samples.nyctaxi.trips
    GROUP BY pickup_zip
""")


display(spark.table(f"`{catalog}`.`{schema}`.trip_summary").orderBy("trips", ascending=False).limit(10))