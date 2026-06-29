# Swiggy Data Warehouse Project Report

## Introduction

The Swiggy Data Warehouse Project was developed to simulate a real-world food delivery analytics platform. The project focuses on storing operational data in a structured warehouse and generating business insights through SQL analytics.

## Problem Statement

Food delivery platforms generate large amounts of transactional data. Business teams require consolidated reporting to analyze customer behavior, restaurant performance, rider efficiency, and revenue trends.

## Solution

A dimensional data warehouse was designed using PostgreSQL. The warehouse consists of one fact table and multiple dimension tables connected through surrogate keys.

## Data Model

### Fact Table

fact_delivery

### Dimension Tables

* dim_customer
* dim_restaurant
* dim_rider
* dim_date

## Implementation Steps

1. Created PostgreSQL database.
2. Designed star schema.
3. Created fact and dimension tables.
4. Loaded sample business data.
5. Executed analytical SQL queries.
6. Generated business reports.

## Analytical Queries

### Revenue Analysis

Calculated restaurant-wise revenue.

### Customer Analysis

Identified top customers based on order frequency.

### Rider Performance Analysis

Measured total deliveries completed by riders.

### Monthly Order Analysis

Tracked order volume trends over time.

## Results

The warehouse successfully generated business metrics including:

* Total Orders
* Revenue by Restaurant
* Top Customers
* Deliveries by Rider
* Monthly Order Trends

## Conclusion

The project demonstrates fundamental Data Engineering concepts including dimensional modeling, SQL analytics, data warehousing, and business reporting. It serves as a practical portfolio project for Data Engineer roles.

## Future Scope

* ETL Automation using Airflow
* Real-time Streaming using Kafka
* Data Processing using Spark
* Dashboard Development using Power BI/Tableau
