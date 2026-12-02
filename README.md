# E-commerce Customer Analytics & RFM Segmentation

**End-to-end data analytics project using SQL Server, Python, and Power BI**

**Author:** Velcy Jadawala

---

## Project Overview

This project analyzes the Online Retail II transactional dataset to understand customer purchasing behaviour, revenue performance, customer retention, and customer value.

The workflow covers data preparation and validation in SQL Server, exploratory data analysis and RFM segmentation in Python, and interactive business reporting in Power BI.

The Power BI report contains a Business Overview and an RFM Analysis page. It includes filters for month, quarter, year, country, customer segment, and churn status.

## Business Objectives

- Understand customer purchasing behaviour and revenue trends.
- Identify high-value customers and customer segments.
- Measure customer inactivity using the project's churn definition.
- Compare customer and revenue performance across segments.
- Explore country-level customer and revenue performance.
- Support customer-retention decisions with an interactive dashboard.

## Dataset

**Dataset:** Online Retail II

The dataset contains retail transaction records covering two periods: 2009–2010 and 2010–2011.

The raw data is prepared and combined in SQL Server before being exported for Python analysis and Power BI reporting.

> Add the original dataset download/source link here, and include any required attribution or licence information when publishing the project.

## Tools & Technologies

| Tool | How it is used |
|---|---|
| SQL Server Management Studio (SSMS) | Database creation, data preparation, validation, quality checks, duplicate handling, and export |
| Python | Data analysis and RFM segmentation |
| Jupyter Notebook | Python analysis environment |
| Pandas / NumPy | Data manipulation and analysis, where used in the notebook |
| Power BI Desktop | Interactive dashboard and visual reporting |
| DAX | Measures and calculations used in the Power BI report |
| Power Query | Data import and transformation in Power BI, where used |

## Project Workflow

### 1. SQL Server — Data Preparation

The SQL scripts are organised in execution order:

1. `01_Create_Database.sql` — creates the project database.
2. `02_Combine_Datasets.sql` — combines the two retail-period datasets.
3. `03_Validate_Data.sql` — validates the combined data and important fields.
4. `04_Data_Quality_Checks.sql` — checks data quality issues.
5. `05_Remove_Duplicates.sql` — identifies and removes duplicate records.
6. `06_Export_Cleaned_Data.sql` — prepares the cleaned data for export.

### 2. Python — Analysis and RFM Segmentation

The Jupyter Notebook is used for the Python analysis. The project applies RFM analysis:

- **Recency:** how recently a customer made a purchase.
- **Frequency:** how often a customer made purchases.
- **Monetary:** how much a customer spent.

Customers are grouped into the segments shown in the Power BI report:

- Champions
- Loyal
- At Risk
- Needs Attention
- New
- Lost

The notebook should be run using the cleaned dataset exported from SQL Server. Update any local file paths in the notebook before running it on another computer.

### 3. Power BI — Interactive Dashboard

The Power BI report contains the following pages:

#### Business Overview

- Total Customers
- Total Revenue
- Churned %
- Average Customer Value
- Customer count by segment
- Revenue by segment
- Customer and revenue trends by month, quarter, and year
- Customer retention by segment
- Filters for month, quarter, year, country, segment, and churn status

#### RFM Analysis

- Segment Performance Summary
- Country Performance Summary
- Top 5 Countries by Average Customer Value
- Average Customer Value by Segment
- Monthly, quarterly, and yearly churn trends
- Segment and country view toggles

## Dashboard Preview

### Business Overview — Customer View

![Business Overview - Customer View](Screenshots/Business_Overview_Customer.webp)

### Business Overview — Revenue View

![Business Overview - Revenue View](Screenshots/Business_Overview_Revenue.webp)

### RFM Analysis — Country View

![RFM Analysis - Country View](Screenshots/RFM_Country.webp)

### RFM Analysis — Segment View

![RFM Analysis - Segment View](Screenshots/RFM_Segment.webp)

## Key Results Shown in the Dashboard

The following values are visible in the current Power BI screenshots. They may change when report filters are applied or the data is refreshed.

| Metric | Displayed result |
|---|---:|
| Total Customers | 5,881 |
| Total Revenue | Approximately $17M |
| Churned % | 50.9% |
| Average Customer Value | $2,954 |

### Customer Count by Segment

| Segment | Customers |
|---|---:|
| Lost | 1,646 |
| Loyal | 1,496 |
| Champions | 1,333 |
| At Risk | 699 |
| Needs Attention | 380 |
| New | 327 |
| **Total** | **5,881** |

### Revenue by Segment

The Business Overview report shows Champions as the largest revenue-contributing segment, followed by Loyal customers. The RFM page provides a segment-level summary for comparing customer count, revenue, and average RFM scores.

> **Currency and metric note:** The dashboard screenshots display a `$` symbol. Confirm the intended reporting currency and formatting before publishing. Also verify that the displayed KPI values and table totals use the same filters and calculation definitions.

## Repository Structure

```text
Ecommerce-Customer-Analytics/
│
├── SQL/
│   ├── 01_Create_Database.sql
│   ├── 02_Combine_Datasets.sql
│   ├── 03_Validate_Data.sql
│   ├── 04_Data_Quality_Checks.sql
│   ├── 05_Remove_Duplicates.sql
│   └── 06_Export_Cleaned_Data.sql
│
├── Python/
│   └── [your Jupyter Notebook].ipynb
│
├── Power BI/
│   └── [your Power BI report].pbix
│
├── Screenshots/
│   ├── Business_Overview_Customer.webp
│   ├── Business_Overview_Revenue.webp
│   ├── RFM_Country.webp
│   └── RFM_Segment.webp
│
├── README.md
└── .gitignore
```

Replace the notebook and Power BI placeholder filenames with the actual filenames in your folders.

## How to Run the Project

1. Download the Online Retail II dataset from its original source.
2. Import the source data into SQL Server using the table names expected by the SQL scripts.
3. Open the SQL scripts in SSMS and execute them in the numbered order. Check each script's comments and prerequisites before running it.
4. Export the cleaned data to the file format expected by the Jupyter Notebook.
5. Open the notebook and update its input file path to the location of your exported data.
6. Run the notebook cells in order to perform the analysis and RFM segmentation.
7. Open the `.pbix` file in Power BI Desktop. If prompted, update the data source path and refresh the report.

## Notes

- The source dataset is not included in this repository unless its redistribution terms permit it. Download it from the original source.
- Do not upload database credentials, connection strings, private data, or local machine paths.
- The Power BI report may need its data source path updated on another computer.
- The screenshots are static previews; use the `.pbix` file to explore the interactive report.

---

**Project:** E-commerce Customer Analytics & RFM Segmentation  
**Author:** Velcy Jadawala
