# IKEA-Customer-Analytics-RFM-

RFM stands for Recency, Frequency, and Monetary Value.
End-to-end customer analytics project using SQL Server, Python, and Power BI, featuring RFM segmentation, customer churn analysis, and interactive dashboards.


# IKEA Gifting – Customer Analytics & RFM Segmentation

## Project Overview

This project focuses on analyzing retail transaction data to understand customer purchasing behaviour, identify valuable customer segments, evaluate customer churn, and derive business insights through interactive dashboards.

The project follows an end-to-end data analytics workflow using SQL Server, Python, Google Colab, and Power BI.

## Objectives

- Analyze retail transactions and customer purchasing patterns.
- Perform customer segmentation using RFM (Recency, Frequency, Monetary) analysis.
- Identify potentially churned customers based on purchase inactivity.
- Evaluate revenue contribution and customer performance across segments.
- Develop an interactive dashboard to support data-driven business decisions.

## Tools & Technologies

- **Database:** SQL Server 2025 Express
- **SQL Environment:** SQL Server Management Studio (SSMS 22)
- **Programming Language:** Python
- **Python Environment:** Google Colab
- **Libraries:** Pandas
- **Data Visualization:** Microsoft Power BI Desktop
- **Data Formats:** ZIP, SQL, Excel
- **Version Control:** GitHub

## Project Workflow

### 1. Dataset Collection

Collected the original IKEA Gifting dataset (`IKEA Gifting Dataset.zip`) as the starting point for the analysis.

### 2. SQL-Based Data Cleaning and Preparation

- Imported the original dataset into SQL Server.
- Used SSMS to write and execute SQL queries for data exploration, cleaning, and preparation.
- Generated the cleaned transaction dataset, `retail_cleaned`, for further analysis.

### 3. Python-Based Customer Analytics

- Imported `retail_cleaned` into Google Colab.
- Used Python and Pandas for data processing and customer-level aggregation.
- Calculated Recency, Frequency, and Monetary values for individual customers.
- Applied RFM scoring on a scale of 1–5.
- Classified customers into six segments:
  - Champions
  - Loyal
  - At Risk
  - New
  - Needs Attention
  - Lost
- Identified churned customers using a 90-day purchase inactivity threshold.
- Integrated customer-level RFM metrics and segmentation results with transaction-level data.
- Exported the final enriched dataset as `ecommerce_dashboard_data.xlsx`.

### 4. Power BI Dashboard Development

Imported the final enriched dataset into Power BI Desktop and developed a three-page interactive dashboard.

**Dashboard Pages:**

**Home**
- Project introduction and navigation.
- Definitions of Recency, Frequency, Monetary, and Churn.

**Business Overview**
- Total Customers, Total Revenue, Average Customer Value, and Churn Percentage.
- Revenue and customer distribution across segments.
- Monthly, quarterly, and yearly performance trends.
- Interactive filters for time period, country, customer segment, and churn status.

**RFM Analysis**
- Customer distribution across RFM segments.
- Segment-wise revenue and average RFM scores.
- Average customer value by segment.
- Churn analysis across different time periods.

## Key Analytical Concepts

| Concept | Description |
|---|---|
| Recency | Days since a customer's last purchase |
| Frequency | Number of purchases made by a customer |
| Monetary | Total spending by a customer |
| RFM Segmentation | Customer classification based on RFM scores |
| Churn Identification | Customers with more than 90 days of purchase inactivity |

## Repository Structure

```text
IKEA-Gifting-Customer-Analytics/
│
├── 01_Dataset/
├── 02_SQL/
├── 03_Cleaned_Data/
├── 04_Python/
├── 05_Final_Dataset/
├── 06_PowerBI/
├── 07_Dashboard_Screenshots/
│
└── README.md
```

*The folders contain the original dataset, SQL scripts, cleaned data, Google Colab notebook, final enriched dataset, Power BI report, and dashboard screenshots, respectively.*

## Project Outcome

Developed an end-to-end customer analytics solution integrating SQL-based data preparation, Python-driven RFM segmentation, churn identification, and interactive Power BI visualization to evaluate customer behaviour and retail business performance.

## Acknowledgement

This project was implemented by following an existing educational project workflow and adapting it to my implementation environment, including Google Colab for Python-based analysis.

## Dataset Reference

The original dataset and its usage details should be referenced in the repository according to the source from which the data was obtained.
