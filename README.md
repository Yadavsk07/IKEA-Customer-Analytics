# IKEA Customer Analytics & RFM Segmentation Dashboard

An end-to-end data analytics project transforming over **1 million raw e-commerce transactions** (2009–2011) into an interactive **Power BI dashboard** featuring Recency, Frequency, and Monetary (RFM) customer segmentation, revenue retention tracking, and churn analysis.

---

## Project Overview

This project walks through a complete analytics pipeline—from raw SQL data ingestion and cleaning to Python-based RFM modeling and executive-level Power BI visualization. The goal is to help retail stakeholders understand **who their highest-value customers are**, track **how revenue trends over time**, and identify **churn risks** across customer segments.

### Tech Stack
* **SQL (SQL Server):** Data consolidation, type conversion, data quality auditing, and exact deduplication.
* **Python (`pandas`, `openpyxl`):** Feature engineering, RFM scoring, customer segmentation, churn flagging, and Excel export.
* **Power BI:** Interactive two-page dashboard with dynamic slicers, KPI cards, and trend visuals.

---

## Data Pipeline & Workflow

### 1. Data Cleaning & Consolidation (SQL)
* Combined two raw transaction tables (`dbo.[Table 1]` and `dbo.[Table 2]`) into a unified `dbo.RetailCombined` table.
* Standardized `InvoiceDate` (`datetime2`) and `Price` (`decimal(10,2)`) using `TRY_CONVERT`.
* Audited missing `Customer_ID` values, null descriptions, failed dates/prices, and negative quantities.
* Removed exact duplicate records using `ROW_NUMBER()` over all columns, outputting a clean dataset of **1,033,036 rows** (`dbo.RetailCleaned`).

### 2. RFM Modeling & Segmentation (Python)
* Filtered to valid transactions with non-null `Customer_ID` and `Quantity > 0`.
* Calculated **Recency** (days since last purchase as of `2011-12-10`), **Frequency** (unique invoices), and **Monetary** (total spend).
* Assigned quintile scores (`1–5`) for `R_Score`, `F_Score`, and `M_Score` using `pd.qcut`.
* Classified customers into **6 actionable segments** (`Champions`, `Loyal`, `At Risk`, `New`, `Needs Attention`, `Lost`) and flagged churn (`Recency > 90 days`).
* Merged RFM scores back onto transaction-level data and exported `EcommerceDashboardData.xlsx` for Power BI.

### 3. Interactive Dashboard (Power BI)
* **Page 1 — Business Overview:** Executive KPIs (Total Revenue, Total Customers, Avg Customer Value, Churned %), Revenue Retention by Segment, and Monthly/Quarterly/Yearly revenue trends.
* **Page 2 — RFM Analysis:** Segment Performance Summary table (customers, revenue, average R/F/M scores), Average Customer Value by segment, and Churned % trends over time.
* **Interactive Controls:** Slicers for `Month`, `Quarter`, `Year`, `Country`, `Segment`, and `IsChurned`, plus a **Clear all slicers** button.

---

## Key Business Insights

| Metric | Value |
| :--- | :--- |
| **Total Revenue** | **$17.37M** ($17,374,804) |
| **Total Customers** | **5,881** |
| **Avg Customer Value** | **$2,954** |
| **Overall Churn Rate** | **50.9%** |

* **Champions drive the business:** Just **1,291 Champions** (~22% of customers) generate **$11.84M** (**68.13%** of total revenue) with an average customer value of **~$9.2K**.
* **Strong loyal base:** The **Loyal** segment adds **$2.70M** from 1,416 customers (~$1.9K avg value).
* **High-value churn risk:** **821 At Risk** customers still represent **$1.59M** in historical revenue (~$1.9K avg value) and are prime candidates for win-back campaigns.
* **Improving retention trend:** Annual churn peaked in 2010 at **56.3%** (up from **40.2%** in 2009) before dropping sharply to **31.5%** in 2011. Within a year, churn consistently declines from Q1 (**48.0%**) to Q4 (**34.1%**).
* **Seasonal revenue peak:** Revenue surges in **Q4** (crossing **$6M**), peaking in **November** just under **$2.5M**.

---

## Segment Performance Summary

| Segment | Total Customers | Total Revenue | Avg R Score | Avg F Score | Avg M Score |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Champions** | 1,291 | $11,836,648 | 4.71 | 4.88 | 4.84 |
| **Loyal** | 1,416 | $2,701,267 | 3.48 | 4.00 | 3.90 |
| **At Risk** | 821 | $1,586,359 | 1.72 | 3.92 | 3.85 |
| **Lost** | 1,524 | $653,885 | 1.45 | 1.56 | 2.10 |
| **New** | 442 | $392,022 | 4.42 | 1.78 | 2.47 |
| **Needs Attention** | 387 | $204,624 | 3.00 | 1.59 | 2.56 |
| **Total** | **5,881** | **$17,374,804** | **3.99** | **4.34** | **4.34** |

---

## Repository Contents

* `SQLQuery1.sql` — SQL scripts for combining, cleaning, auditing, and deduplicating raw retail data.
* `IKEA RFM Segmentation.ipynb` — Python notebook for RFM calculation, customer scoring, segmentation, and Excel export.
* `IKEA Dashboard.pdf` — PDF export of the two-page interactive Power BI dashboard.
